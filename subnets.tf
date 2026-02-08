# public-subnets
resource "aws_subnet" "public-subnet-1" {
  vpc_id     = aws_vpc.tier-3-vpc.id
  cidr_block = "10.0.1.0/24"
  availability_zone  = "ap-south-2a"

  tags = {
    Name = "public-subnet-1"
  }
}

resource "aws_subnet" "public-subnet-2" {
  vpc_id     = aws_vpc.tier-3-vpc.id
  cidr_block = "10.0.2.0/24"
  availability_zone = "ap-south-2b"

  tags = {
    Name = "public-subnet-2"
  }
}

# internetgateway for public subnets
resource "aws_internet_gateway" "tier-3-igw" {
  vpc_id = aws_vpc.tier-3-vpc.id

  tags = {
    Name = "tier-3-igw"
  }
}

# public-rt

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.tier-3-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.tier-3-igw.id
  }

  tags = {
    Name = "public-route-table"
  }
}

resource "aws_route_table_association" "public_subnet_1_assoc" {
  subnet_id      = aws_subnet.public-subnet-1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_subnet_2_assoc" {
  subnet_id      = aws_subnet.public-subnet-2.id
  route_table_id = aws_route_table.public_rt.id
}



# private-subnets

# NAT-instance subnets
resource "aws_subnet" "private-subnet-1" {
  vpc_id     = aws_vpc.tier-3-vpc.id
  cidr_block = "10.0.101.0/24"
  availability_zone = "ap-south-2a"

  tags = {
    Name = "private-subnet-1"
  }
}

resource "aws_subnet" "private-subnet-2" {
  vpc_id     = aws_vpc.tier-3-vpc.id
  cidr_block = "10.0.102.0/24"
  availability_zone = "ap-south-2b"

  tags = {
    Name = "private-subnet-2"
  }
}

# eip for NAT instance
resource "aws_eip" "tier-3-eip" {
  domain   = "vpc"
}

# nat-instance
resource "aws_nat_gateway" "tier-3-nat-gw" {
  allocation_id = aws_eip.tier-3-eip.id
  subnet_id     = aws_subnet.public-subnet-1.id

  tags = {
    Name = "tier-3-nat-gw"
  }
  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.tier-3-igw]
}

resource "aws_route_table" "private-rt" {
  vpc_id = aws_vpc.tier-3-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.tier-3-nat-gw.id
  }

  tags = {
    Name = "private-rt"
  }
}

resource "aws_route_table_association" "private_subnet_1_assoc" {
  subnet_id      = aws_subnet.private-subnet-1.id
  route_table_id = aws_route_table.private-rt.id
}

resource "aws_route_table_association" "private_subnet_2_assoc" {
  subnet_id      = aws_subnet.private-subnet-2.id
  route_table_id = aws_route_table.private-rt.id
}

# DB-subnets
resource "aws_subnet" "private-subnet-db1" {
  vpc_id     = aws_vpc.tier-3-vpc.id
  cidr_block = "10.0.201.0/24"
  availability_zone = "ap-south-2a"

  tags = {
    Name = "private-subnet-db1"
  }
}

resource "aws_subnet" "private-subnet-db2" {
  vpc_id     = aws_vpc.tier-3-vpc.id
  cidr_block = "10.0.202.0/24"
  availability_zone = "ap-south-2b"

  tags = {
    Name = "private-subnet-db2"
  }
}

resource "aws_route_table" "private-db-rt" {
  vpc_id = aws_vpc.tier-3-vpc.id

  tags = {
    Name = "private-db-rt"
  }
}

resource "aws_route_table_association" "private_db1_assoc" {
  subnet_id      = aws_subnet.private-subnet-db1.id
  route_table_id = aws_route_table.private-db-rt.id
}

resource "aws_route_table_association" "private_db2_assoc" {
  subnet_id      = aws_subnet.private-subnet-db2.id
  route_table_id = aws_route_table.private-db-rt.id
}



