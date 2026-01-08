terraform {
  required_version = ">= 1.6"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket         = "pragma-reto-aws-terraform-statexd"
    key            = "network/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "pragma_terraform-locks"
  }
}

data "terraform_remote_state" "security" {
  backend = "s3"

  config = {
    bucket         = "pragma-reto-aws-terraform-statexd"
    key            = "security/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "pragma_terraform-locks"
  }
}

data "terraform_remote_state" "edge" {
  backend = "s3"

  config = {
    bucket         = "pragma-reto-aws-terraform-statexd"
    key            = "edge/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "pragma_terraform-locks"
  }
}