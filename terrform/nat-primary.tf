resource "aws_eip" "nat_eip" {

  domain = "vpc"

  tags = {
    Name = "nat-eip"
  }
}

resource "aws_nat_gateway" "primary_nat" {

  allocation_id = aws_eip.nat_eip.id

  subnet_id = aws_subnet.public_a.id

  tags = {
    Name = "primary-nat"
  }

  depends_on = [
    aws_internet_gateway.primary_igw
  ]
}

