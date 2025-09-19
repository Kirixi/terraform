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
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "demo-s3-terraform-state-locking"
  }

}


provider "aws" {
  region = "ap-southeast-1"
}

# resource "aws_s3_bucket" "test_bucket" {
#   bucket = "tf-demo-test-bucket-wk3"

#   tags = {
#     Environment = "Dev"
#   }
# }
