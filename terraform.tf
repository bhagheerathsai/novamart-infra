terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "novamart-sales20251130082646454400000001"
    region = "us-east-1"
  }

}