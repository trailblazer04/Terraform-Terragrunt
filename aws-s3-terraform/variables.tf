variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-south-1"
}

variable "logging_bucket_name" {
  description = "Name for logging bucket (access logs)"
  type        = string
}

variable "main_bucket_name" {
  description = "Name for main S3 bucket"
  type        = string
}

variable "common_tags" {
  description = "Common tags for AWS resources"
  type        = map(string)
  default = {
    Environment = "dev"
    Owner       = "Leo"
  }
}