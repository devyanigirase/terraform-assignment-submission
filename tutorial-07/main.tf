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

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"]
}

output "ami_id" {
  description = "The ID of the Ubuntu AMI"
  value       = data.aws_ami.ubuntu.id
}

output "ami_name" {
  description = "The name of the Ubuntu AMI"
  value       = data.aws_ami.ubuntu.name
}

