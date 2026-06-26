resource "aws_route_table" "dr_public_rt" {

  provider = aws.dr

  vpc_id = aws_vpc.dr_vpc.id

  route {
    cidr_block = "0.0.0.0/0"

    gateway_id = aws_internet_gateway.dr_igw.id

  }

  tags = {
    Name = "dr-public-rt"
  }
}

resource "aws_route_table_association" "dr_public_a" {

  provider = aws.dr

  subnet_id = aws_subnet.dr_public_a.id

  route_table_id = aws_route_table.dr_public_rt.id
}

resource "aws_route_table_association" "dr_public_b" {

  provider = aws.dr

  subnet_id = aws_subnet.dr_public_b.id

  route_table_id = aws_route_table.dr_public_rt.id
}

resource "aws_route_table" "dr_private_rt" {

  provider = aws.dr

  vpc_id = aws_vpc.dr_vpc.id

  route {
    cidr_block = "0.0.0.0/0"

    nat_gateway_id = aws_nat_gateway.dr_nat.id

  }

  tags = {
    Name = "dr-private-rt"
  }
}

resource "aws_route_table_association" "dr_private_a" {

  provider = aws.dr

  subnet_id = aws_subnet.dr_private_a.id

  route_table_id = aws_route_table.dr_private_rt.id
}

resource "aws_route_table_association" "dr_private_b" {

  provider = aws.dr

  subnet_id = aws_subnet.dr_private_b.id

  route_table_id = aws_route_table.dr_private_rt.id
}

