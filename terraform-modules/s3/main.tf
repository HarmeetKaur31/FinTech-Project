provider "aws" {
  region = "us-east-2"
}

# Invoke the modular compliance bucket creation tier cleanly
module "infrastructure_compliance_storage" {
  source      = "./s3_compliance_bucket"
  environment = "production"

  # 🎯 DYNAMIC INPUT: Simply add or append bucket name strings to this variable array block
  bucket_names = [
    #"harmeet-2026-tfstate",
    #"harmeet-dvc-data-lake",
    #"harmeet-rawdata-applog",
    "harmeet-sample-remotestate-bucket"
  ]
}

# Output tracking loop maps straight to your terminal screen for verification
output "deployed_infrastructure_storage_arns" {
  value = module.infrastructure_compliance_storage.bucket_arns
}
