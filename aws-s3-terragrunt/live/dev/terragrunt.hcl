# live/dev/terragrunt.hcl

terraform {
  source = "../../modules/s3_bucket"
}

# remote state configuration using S3 + DynamoDB for locking
remote_state {
  backend = "s3"

  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }

  config = {
    bucket         = "my-terraform-state-bucket"
    key            = "${path_relative_to_include()}/terraform.tfstate"
    region         = "ap-south-1"
    encrypt        = true
    dynamodb_table = "terraform-lock-table"
  }
}

inputs = {
  logging_bucket_name = "leo-logging-bucket-terragrunt-demo"
  main_bucket_name    = "leo-main-bucket-terragrunt-demo"
  tags = {
    Environment = "dev"
    Owner       = "Leo"
  }
}

// terraform {
//   source = "../..//modules/s3-bucket"
// }

// inputs = {
//   bucket_name        = "my-terragrunt-bucket-leo"
//   versioning_enabled = true
//   logging_bucket     = "my-logging-bucket-leo"  # another bucket for logs
//   tags = {
//     Environment = "Dev"
//     Owner       = "Leo"
//   }
// }