output "bucket_name" {

description = "Terraform State Bucket Name"

value = aws_s3_bucket.terraform_state.bucket
}

output "dynamodb_table_name" {

description = "Terraform Lock Table Name"

value = aws_dynamodb_table.terraform_lock.name
}

