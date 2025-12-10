# the module is called 

module "s3" {
  source              = "./modules/s3_bucket"

  logging_bucket_name = var.logging_bucket_name
  main_bucket_name    = var.main_bucket_name
  tags                = var.common_tags
}