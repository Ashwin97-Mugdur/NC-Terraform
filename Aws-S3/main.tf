terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.34.0"
    }
    random = {
      source = "hashicorp/random"
      version = "3.8.1"
    }
  }
  backend "s3" {
    bucket = "f480ed0279c68718"
    key = "backend.tfstate"
    region = "eu-north-1"
  }
}

provider "aws" {
  # Configuration options
  region = "eu-north-1"
}

provider "random" {
  # Configuration options
}

resource "random_id" "raid" {
  byte_length = 8
}
resource "aws_s3_bucket" "demo-bucket" {
    bucket = "${random_id.raid.hex}"
}

resource "aws_s3_object" "bucket_data" {
  bucket = aws_s3_bucket.demo-bucket.bucket
  source = "./myfile.txt"
  key = "myfile.txt"
}

output "randomoutput" {
  value = random_id.raid.hex
}

