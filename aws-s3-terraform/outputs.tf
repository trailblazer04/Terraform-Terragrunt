output "logging_bucket_id" {
  description = "ID of the logging bucket"
  value       = module.s3.logging_bucket_id
}

output "main_bucket_id" {
  description = "ID of the main S3 bucket"
  value       = module.s3.main_bucket_id
}

output "main_bucket_arn" {
  description = "ARN of the main S3 bucket"
  value       = module.s3.main_bucket_arn
}