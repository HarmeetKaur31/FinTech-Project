terraform {
  backend "s3" {
    bucket       = "chandigarh-dec-2026-tfstate"
    key          = "product-name/envs/network.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }
}
