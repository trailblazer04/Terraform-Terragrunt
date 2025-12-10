
# Logging bucket to store S3 access logs
module "logging_bucket" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "5.9.0"

  bucket = var.logging_bucket_name

  force_destroy = true
  tags          = var.tags
}

# Main bucket with versioning, encryption, logging
module "main_bucket" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "5.9.0"

  bucket = var.main_bucket_name

  # Enable Versioning
  versioning = {
    enabled = true
  }

  # Enable Server Access Logging
  logging = {
    target_bucket = module.logging_bucket.s3_bucket_id
    target_prefix = "s3-access-logs/"
  }
  
  tags = var.tags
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
