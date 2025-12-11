variable "logging_bucket_name" {
  description = "Bucket name for logging bucket"
  type        = string
}

variable "main_bucket_name" {
  description = "Bucket name for main bucket"
  type        = string
}

variable "tags" {
  description = "Tags to apply to buckets"
  type        = map(string)
  default     = {}
}