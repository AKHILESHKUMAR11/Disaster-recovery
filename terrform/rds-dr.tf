########################################
# DR RDS SUBNET GROUP
########################################

resource "aws_db_subnet_group" "dr_rds_subnet_group" {

  provider = aws.dr

  name = "dr-rds-subnet-group"

  subnet_ids = [
    aws_subnet.dr_private_a.id,
    aws_subnet.dr_private_b.id
  ]

  tags = {
    Name = "dr-rds-subnet-group"
  }
}

########################################
# DR RDS SECURITY GROUP
########################################

resource "aws_security_group" "dr_rds_sg" {

  provider = aws.dr

  name        = "dr-rds-sg"
  description = "DR PostgreSQL Security Group"

  vpc_id = aws_vpc.dr_vpc.id

  ingress {

    from_port = 5432
    to_port   = 5432
    protocol  = "tcp"

    cidr_blocks = [
      "10.1.0.0/16"
    ]
  }

  egress {

    from_port = 0
    to_port   = 0
    protocol  = "-1"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  tags = {
    Name = "dr-rds-sg"
  }
}

########################################
# DR CROSS REGION READ REPLICA
########################################

resource "aws_db_instance" "dr_postgres_replica" {

  provider = aws.dr

  identifier = "dr-postgres-replica"

  replicate_source_db = aws_db_instance.primary_postgres.arn

  instance_class = "db.t3.micro"

  storage_encrypted = true

  kms_key_id = aws_kms_key.dr_rds_key.arn

  publicly_accessible = false

  skip_final_snapshot = true

  db_subnet_group_name = aws_db_subnet_group.dr_rds_subnet_group.name

  vpc_security_group_ids = [
    aws_security_group.dr_rds_sg.id
  ]

  depends_on = [
    aws_db_instance.primary_postgres,
    aws_kms_key.dr_rds_key
  ]

  tags = {
    Name = "dr-postgres-replica"
  }
}
