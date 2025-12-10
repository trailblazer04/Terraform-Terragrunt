Commands:

terraform init -> terraform initialization

terraform init -upgrade -> if any changes are made

terraform validate -> Validate configuration (syntax errors)

terraform plan -> Create a plan — see what Terraform intends to do

terraform apply -> Apply the changes — actually create/update resources

terraform apply -auto-approve -> (Optional) — If required non-interactive apply 

terraform destroy -> Destroy the resources

s3 bucket with versioning encryption and loggings 

All in one code -> main.tf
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

Structuring Terraform project properly.

Terraform best practices:
	•	splitting your code into logical files
	•	adding variables
	•	adding outputs
	•	making code reusable
	•	keeping main.tf clean and organized

Professional-level Terraform project structure + complete code + explanations.

Terraform Project Structure

aws-s3-terraform/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── providers.tf
└── terraform.tfvars   (optional)