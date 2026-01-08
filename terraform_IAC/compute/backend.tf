terraform {
  backend "s3" {
    bucket         = "pragma-reto-aws-terraform-statexd"
    key            = "compute/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "pragma_terraform-locks"
    encrypt        = true
  }
}