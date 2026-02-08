# vpc
resource "aws_vpc" "tier-3-vpc" {
  cidr_block       = "10.0.0.0/16"

  tags = {
    Name = "tier-3-vpc"
  }
}