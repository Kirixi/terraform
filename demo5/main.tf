terraform {
  required_version = ">= 1.0.0" # Ensure that the Terraform version is 1.0.0 or higher

  required_providers {
    aws = {
      source  = "hashicorp/aws" # Specify the source of the AWS provider
      version = "~> 5.78.0"     # Use a version of the AWS provider that is compatible with version
    }
  }
  backend "s3" {
    bucket         = "zgprod-s3-terraform"
    key            = "demo/sre/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "demo-s3-terraform-state-locking"
  }

}


provider "aws" {
  region = "ap-southeast-1"
}


module "create_bucket" {
  source      = "./s3"
  bucket_name = "new-demo-test-sesssion"
}

output "create_buck_arn" {
  value = module.create_bucket
}
