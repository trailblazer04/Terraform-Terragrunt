variable "bucket_name" {
  type = string
  description = "Base name for the S3 bucket"
}

variable "versioning_enabled" {
  type    = bool
  default = true
}

variable "logging_bucket" {
  type = string
  description = "Bucket for access logs"
}

variable "tags" {
  type    = map(string)
  default = {}
}