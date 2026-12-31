terraform {
  backend "s3" {
    bucket         = "chandigarh-dec-2026-tfstate"
    key            = "product-name/envs/platform_iam.tfstate"
    region         = "us-east-2"
    encrypt        = true
    
    # Enable new native locking
    use_lockfile   = true 

  }
}
