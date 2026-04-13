terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.34.0"
    }
  }
}

provider "aws" {
  # Configuration options
  region = var.region
}

resource "aws_instance" "myserver" {
    ami = "ami-073130f74f5ffb161"
    instance_type = "t3.small"

    tags = {
      Name = "Ashwin"
    }
}

