########################################
# PRIMARY RDS SUBNET GROUP
########################################

resource "aws_db_subnet_group" "primary_rds_subnet_group" {

  name = "primary-rds-subnet-group"

  subnet_ids = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id
  ]

  tags = {
    Name = "primary-rds-subnet-group"
  }
}

########################################
# PRIMARY RDS SECURITY GROUP
########################################

resource "aws_security_group" "primary_rds_sg" {

  name        = "primary-rds-sg"
  description = "PostgreSQL Access"
  vpc_id      = aws_vpc.primary_vpc.id

  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "primary-rds-sg"
  }
}

########################################
# PRIMARY POSTGRESQL
########################################

resource "aws_db_instance" "primary_postgres" {

  identifier = "prod-postgres"

  engine         = "postgres"
  engine_version = "16"

  instance_class = "db.t3.micro"

  allocated_storage = 20

  db_name  = "appdb"
  username = "postgres"
  password = "Password123!"

  storage_encrypted = true

  multi_az = true

  backup_retention_period = 7

  publicly_accessible = false

  skip_final_snapshot = true

  db_subnet_group_name = aws_db_subnet_group.primary_rds_subnet_group.name

  vpc_security_group_ids = [
    aws_security_group.primary_rds_sg.id
  ]

  tags = {
    Name = "prod-postgres"
  }
}
