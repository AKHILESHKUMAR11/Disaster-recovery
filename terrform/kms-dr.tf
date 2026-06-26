resource "aws_kms_key" "dr_rds_key" {

  provider = aws.dr

  description = "KMS key for DR RDS"

  deletion_window_in_days = 7
}

resource "aws_kms_alias" "dr_rds_alias" {

  provider = aws.dr

  name = "alias/dr-rds-key"

  target_key_id = aws_kms_key.dr_rds_key.key_id
}
