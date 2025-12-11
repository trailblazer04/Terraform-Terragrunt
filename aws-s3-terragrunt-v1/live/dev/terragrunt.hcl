terraform {
  source = "../../modules/s3-bucket"
}

inputs = {
  bucket_name        = "leo-terragrunt-demo-bucket"
  versioning_enabled = true
  logging_bucket     = "leo-s3-logging-bucket"   # create this bucket manually
  tags = {
    Environment = "Dev"
    Owner       = "Leo"
  }
}

# Provider configuration
# Terragrunt will generate provider.tf
generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"

  contents = <<EOF
provider "aws" {
  region = "ap-south-1"
}
EOF
}