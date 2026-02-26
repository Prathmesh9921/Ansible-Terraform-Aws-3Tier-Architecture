provider "aws" {
  region = var.region
}

## Create a VPC
resource "aws_vpc" "my-vpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "${var.project_name}-vpc"
  }
}

## Create a private subnet 1
resource "aws_subnet" "private-subnet-1" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = var.private-1-cidr
  availability_zone = var.az-1
  tags = {
    Name = "${var.project_name}-private-subnet-1"
  }
}

## Create a private subnet 2
resource "aws_subnet" "private-subnet-2" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = var.private-2-cidr
  availability_zone = var.az-2
  tags = {
    Name = "${var.project_name}-private-subnet-2"
  }
}

## Create a public subnet 1
resource "aws_subnet" "public-subnet-1" {
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = var.public-cidr
  availability_zone = var.az-3
  map_public_ip_on_launch = true
  tags = {
    Name = "${var.project_name}-public-subnet"
  }
}

## Create a internet gatway
resource "aws_internet_gateway" "my-igw" {
  vpc_id = aws_vpc.my-vpc.id
  tags = {
    Name = "${var.project_name}-IGW"
  }
}

## create a Elastic ip
resource "aws_eip" "nat-eip" {
  domain = "vpc"
}

## Create a NAT gateway
resource "aws_nat_gateway" "my_nat" {
  allocation_id = aws_eip.nat-eip.id
  subnet_id = aws_subnet.public-subnet-1.id
  tags = {
    Name = "${var.project_name}-NAT-gateway"
  }
}

## Create a Route table for NAT gateway
resource "aws_route_table" "nat-RT" {
  vpc_id = aws_vpc.my-vpc.id
}

## Add a route in nat route table
resource "aws_route" "nat-route" {
  route_table_id = aws_route_table.nat-RT.id
   destination_cidr_block = "0.0.0.0/0"
   gateway_id = aws_nat_gateway.my_nat.id
}

## Subnet association for nat gateway
resource "aws_route_table_association" "private1-subnet-association" {
  route_table_id = aws_route_table.nat-RT.id
  subnet_id = aws_subnet.private-subnet-1.id
}

resource "aws_route_table_association" "private2-subnet-association" {
  route_table_id = aws_route_table.nat-RT.id
  subnet_id = aws_subnet.private-subnet-2.id
}

## create a Default Route Table
resource "aws_default_route_table" "main-RT" {
  default_route_table_id = aws_vpc.my-vpc.default_route_table_id
  tags = {
    Name = "${var.project_name}-Main-RT"
  }
}

## Add a route in main RT
resource "aws_route" "igw-route" {
  route_table_id = aws_default_route_table.main-RT.id
  destination_cidr_block = var.IGW-cidr
  gateway_id = aws_internet_gateway.my-igw.id
}

# create a security group

resource "aws_security_group" "my_sg" {
  vpc_id = aws_vpc.my-vpc.id
  name = "${var.project_name}-SG"
  description = "allow ssh,http,mysql traffic"
  ingress {
    protocol = "tcp"
    to_port = 22
    from_port = 22
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    protocol = "tcp"
    to_port = 80
    from_port = 80
    cidr_blocks = ["0.0.0.0/0"]
  }
ingress {
    protocol = "tcp"
    to_port = 3306
    from_port = 3306
    cidr_blocks = ["0.0.0.0/0"]
   }
   egress {
    protocol = -1
    to_port = 0
    from_port = 0
    cidr_blocks = ["0.0.0.0/0"]
   }
   depends_on = [ aws_vpc.my-vpc ] # explicite dependency
}

## create a proxy server 
resource "aws_instance" "proxy-server" {
  subnet_id = aws_subnet.public-subnet-1.id
  ami = var.ami
  key_name = var.key_name
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  tags = {
    Name = "${var.project_name}-proxy-server"
  }
  depends_on = [ aws_security_group.my_sg ]
}

## create a application server 
resource "aws_instance" "application-server" {
  subnet_id = aws_subnet.private-subnet-1.id
  ami = var.ami
  key_name = var.key_name
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  tags = {
    Name = "${var.project_name}-Application-server"
  }
  depends_on = [ aws_security_group.my_sg ]
}

## create a DB server 
resource "aws_instance" "DB-server" {
  subnet_id = aws_subnet.private-subnet-2.id
  ami = var.ami
  key_name = var.key_name
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  tags = {
    Name = "${var.project_name}-DB-server"
  }
  depends_on = [ aws_security_group.my_sg ]
}