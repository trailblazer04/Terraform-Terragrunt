variable "bucket_name" {
  type = string
}

variable "versioning_enabled" {
  type    = bool
  default = true
}

variable "logging_bucket" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}