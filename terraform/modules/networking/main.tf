# ---------------------------
# VPC
# ---------------------------
resource "aws_vpc" "starttech_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "starttech-vpc"
  }
}

# ---------------------------
# Internet Gateway
# ---------------------------
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.starttech_vpc.id

  tags = {
    Name = "starttech-igw"
  }
}

# ---------------------------
# Public Subnets (for ALB + NAT Gateways)
# ---------------------------
resource "aws_subnet" "public" {
  count                   = 2
  vpc_id                  = aws_vpc.starttech_vpc.id
  cidr_block              = "10.0.${count.index}.0/24"
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name                     = "starttech-public-${count.index}"
    "kubernetes.io/role/elb" = "1"
  }
}

# ---------------------------
# Private Subnets (for EKS workers + ElastiCache)
# ---------------------------
resource "aws_subnet" "private" {
  count             = 2
  vpc_id            = aws_vpc.starttech_vpc.id
  cidr_block        = "10.0.${count.index + 10}.0/24"
  availability_zone = data.aws_availability_zones.available.names[count.index]

  tags = {
    Name                              = "starttech-private-${count.index}"
    "kubernetes.io/role/internal-elb" = "1"
  }
}

# ---------------------------
# Availability Zones data source
# ---------------------------
data "aws_availability_zones" "available" {
  state = "available"
}

# ---------------------------
# Elastic IPs + NAT Gateways (one per public subnet)
# ---------------------------
resource "aws_eip" "nat" {
  count  = 2
  domain = "vpc"
}

resource "aws_nat_gateway" "nat" {
  count         = 2
  allocation_id = aws_eip.nat[count.index].id
  subnet_id     = aws_subnet.public[count.index].id

  tags = {
    Name = "starttech-nat-${count.index}"
  }

  depends_on = [aws_internet_gateway.igw]
}

# ---------------------------
# Public Route Table
# ---------------------------
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.starttech_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "starttech-public-rt"
  }
}

resource "aws_route_table_association" "public" {
  count          = 2
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

# ---------------------------
# Private Route Tables (one per AZ, pointing at that AZ's NAT)
# ---------------------------
resource "aws_route_table" "private" {
  count  = 2
  vpc_id = aws_vpc.starttech_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat[count.index].id
  }

  tags = {
    Name = "starttech-private-rt-${count.index}"
  }
}

resource "aws_route_table_association" "private" {
  count          = 2
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private[count.index].id
}
