terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "midhun-tf-state-539839664650"
    key            = "lab1/terraform.tfstate"
    region         = "ap-south-2"
    dynamodb_table = "midhun-tf-lock"
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region
}
