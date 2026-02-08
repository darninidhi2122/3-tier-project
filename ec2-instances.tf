# public subnet instances
resource "aws_instance" "public-ec2-2a" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public-subnet-1.id
  key_name                    = var.key_name
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.internet-facing-lb-sg.id
  ]

  tags = {
    Name = "public-ec2-2a"
  }
}

resource "aws_instance" "public-ec2-2b" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public-subnet-2.id
  key_name                    = var.key_name
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.internet-facing-lb-sg.id
  ]

  tags = {
    Name = "public-ec2-2b"
  }
}

# private subnet instances

resource "aws_instance" "private_app_ec2_2a" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.private-subnet-1.id
  key_name      = var.key_name

  vpc_security_group_ids = [
    aws_security_group.private-sg.id
  ]

  tags = {
    Name = "private-app-ec2-2a"
  }
}

resource "aws_instance" "private_app_ec2_2b" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.private-subnet-2.id
  key_name      = var.key_name

  vpc_security_group_ids = [
    aws_security_group.private-sg.id
  ]

  tags = {
    Name = "private-app-ec2-2b"
  }
}

# db subnet ec2 instance

resource "aws_instance" "private_db_ec2_2a" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.private-subnet-db1.id
  key_name      = var.key_name

  vpc_security_group_ids = [
    aws_security_group.private-db-sg.id
  ]

  tags = {
    Name = "private-db-ec2-2a"
  }
}

resource "aws_instance" "private_db_ec2_2b" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.private-subnet-db2.id
  key_name      = var.key_name

  vpc_security_group_ids = [
    aws_security_group.private-db-sg.id
  ]

  tags = {
    Name = "private-db-ec2-2b"
  }
}




