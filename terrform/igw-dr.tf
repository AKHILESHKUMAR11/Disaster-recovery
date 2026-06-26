resource "aws_internet_gateway" "dr_igw" {

  provider = aws.dr

  vpc_id = aws_vpc.dr_vpc.id

  tags = {
    Name = "dr-igw"
  }
}

