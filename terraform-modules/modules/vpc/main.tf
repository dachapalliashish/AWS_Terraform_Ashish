# HUB VPC creation
resource "aws_vpc" "Hub_VPC" {
  cidr_block = var.Hub_VPC_cidr
  enable_dns_support = true
  enable_dns_hostnames = true

  tags = {
    Name = "Hub-VPC"
  }
}

# HUB VPC Public Subnet creation
resource "aws_subnet" "Hub_VPC_public_subnet" {
  vpc_id = aws_vpc.Hub_VPC.id
  cidr_block = var.Hub_VPC_public_subnet_cidr
  map_public_ip_on_launch = true
  availability_zone = "${var.aws_region}a"

  tags = {
    Name = "public-subnet"
  }
}

# HUB VPC Private Subnet creation
resource "aws_subnet" "Hub_VPC_private_subnet" {
  vpc_id = aws_vpc.Hub_VPC.id
  cidr_block = var.Hub_VPC_private_subnet_cidr
  availability_zone = "${var.aws_region}a"

  tags = {
    Name = "private-subnet"
  }
}

# HUB VPC IGW creation
resource "aws_internet_gateway" "Hub_IGW" {
  vpc_id = aws_vpc.Hub_VPC.id

  tags = {
    Name = "HUB-IGW"
  }
}

# EIP allocation for NAT
resource "aws_eip" "Hub_NAT_EIP" {
  domain = "vpc"

  tags = {
    Name = "Eip"
  }
}

# Nat gateway creation
resource "aws_nat_gateway" "Hub_NAT" {
    allocation_id = aws_eip.Hub_NAT_EIP.id
    subnet_id = aws_subnet.Hub_VPC_public_subnet.id

    depends_on = [ aws_internet_gateway.Hub_IGW ]

    tags = {
      Name = "Hub-NAT"
    }
}

# HUB VPC Public Route Table creation
resource "aws_route_table" "Hub_public_RT" {
  vpc_id = aws_vpc.Hub_VPC.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.Hub_IGW.id
  }

  tags = {
    Name = "Public-RT"
  }
}

# HUB VPC Public Route Table Association creation
resource "aws_route_table_association" "Hub_public_RT_assoc" {
  subnet_id = aws_subnet.Hub_VPC_public_subnet.id
  route_table_id = aws_route_table.Hub_public_RT.id
}

# HUB VPC Private Route Table creation
resource "aws_route_table" "Hub_private_RT" {
  vpc_id = aws_vpc.Hub_VPC.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.Hub_NAT.id
  }

  tags = {
    Name = "Private-RT"
  }
}

# HUB VPC Private Route Table Association creation
resource "aws_route_table_association" "Hub_private_RT_assoc" {
  subnet_id = aws_subnet.Hub_VPC_private_subnet.id
  route_table_id = aws_route_table.Hub_private_RT.id
}
