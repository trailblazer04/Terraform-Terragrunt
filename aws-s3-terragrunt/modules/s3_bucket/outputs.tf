output "logging_bucket_id" {
  value = module.logging_bucket.s3_bucket_id
}

output "main_bucket_id" {
  value = module.main_bucket.s3_bucket_id
}

output "main_bucket_arn" {
  value = module.main_bucket.s3_bucket_arn
}