output "logging_bucket_id" {
  description = "ID of the S3 logging bucket"
  value       = module.logging_bucket.s3_bucket_id
}

output "main_bucket_id" {
  description = "ID of the main S3 bucket"
  value       = module.main_bucket.s3_bucket_id
}

output "main_bucket_arn" {
  description = "ARN of the main S3 bucket"
  value       = module.main_bucket.s3_bucket_arn
}