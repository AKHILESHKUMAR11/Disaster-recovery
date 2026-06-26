resource "aws_eip" "dr_nat_eip" {

  provider = aws.dr

  domain = "vpc"
}

resource "aws_nat_gateway" "dr_nat" {

  provider = aws.dr

  allocation_id = aws_eip.dr_nat_eip.id

  subnet_id = aws_subnet.dr_public_a.id

  depends_on = [
    aws_internet_gateway.dr_igw
  ]

  tags = {
    Name = "dr-nat"
  }
}

