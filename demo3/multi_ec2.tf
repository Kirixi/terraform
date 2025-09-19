terraform {
  required_version = ">= 1.0.0" # Ensure that the Terraform version is 1.0.0 or higher

  required_providers {
    aws = {
      source  = "hashicorp/aws" # Specify the source of the AWS provider
      version = "~> 5.78.0"     # Use a version of the AWS provider that is compatible with version
    }
  }
  backend "s3" {
    bucket       = "terraform-s3-demo-desmond"
    key          = "global/s3/sre/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }

}

provider "aws" {
  region = "ap-southeast-1"
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "wk" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = "subnet-0d9fbee9ab46d6ba6"
  instance_type = "t2.micro"

  count      = 3
  depends_on = []

  tags = {
    Name = "demo-${count.index + 1}"
  }
}

output "names" {
  value       = aws_instance.wk[*].id
  description = "List of names for the created EC2 instances"
  sensitive   = false
}
