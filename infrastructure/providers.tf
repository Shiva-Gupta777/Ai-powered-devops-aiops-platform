terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  //Connect your main Terraform project to S3

  backend "s3" {
    bucket       = "aiops-ecommerce-tfstate-897126535448-ap-south-1"
    key          = "ecommerce/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}



provider "aws" {
  region = "ap-south-1"
}