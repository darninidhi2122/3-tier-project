# public-subnet-sg
resource "aws_security_group" "internet-facing-lb-sg" {
  name        = "internet-facing-lb-sg"
  description = "external LB SG"
  vpc_id      = aws_vpc.tier-3-vpc.id

  tags = {
    Name = "internet-facing-lb-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow-all-traffic" {
  security_group_id = aws_security_group.internet-facing-lb-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "allow-all-traffic-port-80" {
  security_group_id = aws_security_group.internet-facing-lb-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow-all-traffic-port-443" {
  security_group_id = aws_security_group.internet-facing-lb-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4-rule" {
  security_group_id = aws_security_group.internet-facing-lb-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv6" {
  security_group_id = aws_security_group.internet-facing-lb-sg.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

# private-subnet-sg
resource "aws_security_group" "private-sg" {
  name        = "private-sg"
  description = "Allow traffic only from internet-facing LB"
  vpc_id      = aws_vpc.tier-3-vpc.id

  tags = {
    Name = "private-sg"
  }
}
resource "aws_vpc_security_group_ingress_rule" "allow_http_from_lb" {
  security_group_id            = aws_security_group.private-sg.id
  referenced_security_group_id = aws_security_group.internet-facing-lb-sg.id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "allow_https_from_lb" {
  security_group_id            = aws_security_group.private-sg.id
  referenced_security_group_id = aws_security_group.internet-facing-lb-sg.id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_from_bastion" {
  security_group_id            = aws_security_group.private-sg.id
  referenced_security_group_id = aws_security_group.internet-facing-lb-sg.id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "private_allow_all_egress_ipv4" {
  security_group_id = aws_security_group.private-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_egress_rule" "private_allow_all_egress_ipv6" {
  security_group_id = aws_security_group.private-sg.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1"
}

# db subnet sg

resource "aws_security_group" "private-db-sg" {
  name        = "private-db-sg"
  description = "Allow DB access only from private app tier"
  vpc_id      = aws_vpc.tier-3-vpc.id

  tags = {
    Name = "private-db-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_db_from_app_tier" {
  security_group_id            = aws_security_group.private-db-sg.id
  referenced_security_group_id = aws_security_group.private-sg.id
  from_port                    = 3306
  to_port                      = 3306
  ip_protocol                  = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "private_db_allow_all_egress" {
  security_group_id = aws_security_group.private-db-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_egress_rule" "private_db_allow_all_egress_ipv6" {
  security_group_id = aws_security_group.private-db-sg.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1"
}




