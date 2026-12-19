terraform {
  backend "s3" {
    bucket         = "sample-remotestate-bucket"
    key            = "product-name/envs/prod/s3.tfstate"
    region         = "ca-central-1"
    encrypt        = true
    
    # Enable new native locking
    use_lockfile   = true 

  }
}