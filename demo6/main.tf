terraform {
  required_version = ">= 1.0.0" # Ensure that the Terraform version is 1.0.0 or higher

  required_providers {
    aws = {
      source  = "hashicorp/aws" # Specify the source of the AWS provider
      version = "~> 5.78.0"     # Use a version of the AWS provider that is compatible with version
    }
  }
  backend "s3" {
    bucket         = "zgwk-s3-terraform"
    key            = "demo/sre/terraform.tfstate"
    region         = "ap-southeast-1"
    encrypt        = true
    dynamodb_table = "demo-s3-terraform-state-locking"
  }
}

provider "aws" {
  region = "ap-southeast-1"
}

resource "aws_secretsmanager_secret" "exp" {
  name        = "demo-secret"
  description = "This is a demo secret created by Terraform"
}

resource "aws_secretsmanager_secret_version" "exp" {
  secret_id     = aws_secretsmanager_secret.exp.id
  secret_string = var.super_secret_value
}


output "name" {
  value       = aws_secretsmanager_secret.exp.name
  description = "The name of the secret created in AWS Secrets Manager"
  sensitive   = false
}
