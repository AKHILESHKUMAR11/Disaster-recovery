resource "aws_vpc" "dr_vpc" {

  provider = aws.dr

  cidr_block = "10.1.0.0/16"

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "dr-vpc"
  }
}

