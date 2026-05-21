resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = var.vpc_name
    Environment = "dev"
  }
}

resource "aws_subnet" "publica_1" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_publica_1_cidr
  availability_zone       = var.az_1
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.vpc_name}-subnet-publica-1"
  }
}

resource "aws_subnet" "publica_2" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_publica_2_cidr
  availability_zone       = var.az_2
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.vpc_name}-subnet-publica-2"
  }
}

resource "aws_subnet" "privada_1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.subnet_privada_1_cidr
  availability_zone = var.az_1

  tags = {
    Name = "${var.vpc_name}-subnet-privada-1"
  }
}

resource "aws_subnet" "privada_2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.subnet_privada_2_cidr
  availability_zone = var.az_2

  tags = {
    Name = "${var.vpc_name}-subnet-privada-2"
  }
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.vpc_name}-igw"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "${var.vpc_name}-rt-public"
  }
}

resource "aws_route_table_association" "publica_1" {
  subnet_id      = aws_subnet.publica_1.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "publica_2" {
  subnet_id      = aws_subnet.publica_2.id
  route_table_id = aws_route_table.public.id
}
