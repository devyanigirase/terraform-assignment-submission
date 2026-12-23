terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  required_version = ">= 1.2.0"
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "terraform_state" {
  bucket = "devyani-terraform-remote-state-20261223"

  tags = {
    Name        = "Terraform Remote State"
    Environment = "Learning"
  }
}
