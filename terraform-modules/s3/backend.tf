terraform {
  backend "s3" {
    bucket         = "chandigarh-dec-2026-tfstate"
    key            = "product-name/envs/prod/s3.tfstate"
    region         = "us-east-2"
    encrypt        = true
    
    # Enable new native locking
    use_lockfile   = true 

  }
}