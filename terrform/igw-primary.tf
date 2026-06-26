resource "aws_internet_gateway" "primary_igw" {

  vpc_id = aws_vpc.primary_vpc.id

  tags = {
    Name = "primary-igw"
  }
}

