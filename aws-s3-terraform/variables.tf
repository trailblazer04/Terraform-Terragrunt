variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "logging_bucket_name" {
  description = "Bucket name for storing S3 access logs"
  type        = string
}

variable "main_bucket_name" {
  description = "Main bucket name"
  type        = string
}

variable "tags" {
  description = "Common tags for resources"
  type        = map(string)
  default = {
    Environment = "dev"
    Owner       = "Leo"
  }
}