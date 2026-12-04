provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "site" {
  bucket = var.site_bucket_name

  tags = {
    Environment = var.env
  }
}

resource "aws_s3_bucket_versioning" "site" {
  bucket = aws_s3_bucket.site
  versioning_configuration {
    status = "Enabled"
  }
}


resource "aws_s3_bucket" "logs" {
  bucket = var.logs_bucket_name

  tags = {
    Environment = var.env
  }
}