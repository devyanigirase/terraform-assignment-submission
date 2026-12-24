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

resource "aws_instance" "app_server" {
  ami           = "ami-01545e17d67f713fd"
  instance_type = "t2.micro"

  tags = {
    Name = "terraform-destroy-infrastructure"
  }
}
