resource "aws_subnet" "dr_public_a" {

  provider = aws.dr

  vpc_id = aws_vpc.dr_vpc.id

  cidr_block = "10.1.1.0/24"

  availability_zone = "ap-southeast-1a"

  map_public_ip_on_launch = true

  tags = {
    Name = "dr-public-a"
  }
}

resource "aws_subnet" "dr_public_b" {

  provider = aws.dr

  vpc_id = aws_vpc.dr_vpc.id

  cidr_block = "10.1.2.0/24"

  availability_zone = "ap-southeast-1b"

  map_public_ip_on_launch = true

  tags = {
    Name = "dr-public-b"
  }
}

resource "aws_subnet" "dr_private_a" {

  provider = aws.dr

  vpc_id = aws_vpc.dr_vpc.id

  cidr_block = "10.1.3.0/24"

  availability_zone = "ap-southeast-1a"

  tags = {
    Name = "dr-private-a"
  }
}

resource "aws_subnet" "dr_private_b" {

  provider = aws.dr

  vpc_id = aws_vpc.dr_vpc.id

  cidr_block = "10.1.4.0/24"

  availability_zone = "ap-southeast-1b"

  tags = {
    Name = "dr-private-b"
  }
}

