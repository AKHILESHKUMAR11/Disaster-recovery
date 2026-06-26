terraform {

  backend "s3" {

    bucket = "akhilesh-dr-terraform-state"
    key    = "dr-project/terraform.tfstate"
    region = "ap-south-1"

    dynamodb_table = "terraform-lock"

    encrypt = true

  }
}

