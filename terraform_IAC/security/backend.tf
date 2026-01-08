terraform {
  backend "s3" {
    bucket         = "pragma-reto-aws-terraform-statexd"
    key            = "security/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "pragma_terraform-locks"
    encrypt        = true
  }
}