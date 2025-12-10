variable "logging_bucket_name" {
  description = "Name for the bucket storing access logs"
  type        = string
}

variable "main_bucket_name" {
  description = "Name for the main data bucket"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the buckets"
  type        = map(string)
  default     = {}
}