provider "aws" {
  region = "ap-south-1"
}

# Logging bucket to store S3 access logs
module "logging_bucket" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "5.9.0"

  bucket = "leo-logging-bucket-demo123"

  force_destroy = true
}

# Main bucket with versioning, encryption, logging
module "main_bucket" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "5.9.0"

  bucket = "leo-main-bucket-demo123"

  # Enable Versioning
  versioning = {
    enabled = true
  }

  # Enable Server Access Logging
  logging = {
    target_bucket = module.logging_bucket.s3_bucket_id
    target_prefix = "s3-access-logs/"
  }
  
  tags = {
    Environment = "dev"
    Owner       = "Leo"
  }
}

# Enable Encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "main_bucket_encryption" {
  bucket = module.main_bucket.s3_bucket_id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
