resource "aws_db_subnet_group" "db_subnet_group" {
  name = "db-subnet-group"

  subnet_ids = [
    aws_subnet.private-subnet-db1.id,
    aws_subnet.private-subnet-db2.id
  ]
}

resource "aws_db_instance" "mysql" {
  identifier              = "free-tier-mysql-db"

  engine                  = "mysql"
  engine_version          = "8.0"
  instance_class          = "db.t3.micro"

  allocated_storage       = 20
  storage_type            = "gp2"

  db_name                 = "tier3db"
  username                = "admin"
  password                = "Admin12345"

  multi_az                = false                  # 🔥 REQUIRED
  backup_retention_period = 0                      # 🔥 REQUIRED
  skip_final_snapshot     = true
  publicly_accessible     = false

  vpc_security_group_ids  = [aws_security_group.private-db-sg.id]
  db_subnet_group_name    = aws_db_subnet_group.db_subnet_group.name

  tags = {
    Name = "free-tier-mysql-db"
  }
}
