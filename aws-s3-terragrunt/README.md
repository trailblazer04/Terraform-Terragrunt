Commands 


terragrunt init
terragrunt init -reconfigure
terragrunt plan
terragrunt apply


full directory layout + config files for using Terragrunt + your custom S3 module to create the logging + main bucket with versioning, logging, encryption.

Folder Structure

aws-s3-terraform/
├── modules/
│   └── s3_bucket/          # your reusable S3 module
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── live/                   # root folder for Terragrunt-managed infra
    └── dev/                # you can add more like prod/ stage/
        ├── terragrunt.hcl
        └── terraform.tfvars  (optional)


