# test aiops run
# ------------------------------------------------------------------- #
# Use this project to provision: an encrypted AWS Elastic File System (EFS) environment
# compliant with enterprise cloud compliance checks (like Checkov's CKV_AWS_42, CKV_AWS_184 rules)
# AUTHOR: Harmeet
# ------------------------------------------------------------------- #

provider "aws" {
  region = "us-east-2"
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Data source to resolve current AWS account ID for use in KMS key policy
data "aws_caller_identity" "current" {}

# Customer-managed KMS key for EFS encryption
resource "aws_kms_key" "efs_cmk" {
  description             = "CMK for harmeet-sandbox-efs encryption"
  deletion_window_in_days = 30
  enable_key_rotation     = true

  # Explicit key policy (resolves CKV2_AWS_64)
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "EnableRootAccountAccess"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        }
        Action   = "kms:*"
        Resource = "*"
      }
    ]
  })

  tags = {
    Name        = "harmeet-sandbox-efs-cmk"
    Environment = "Dev"
  }
}

# EFS File System with encryption enabled using the customer-managed KMS key
resource "aws_efs_file_system" "demo_efs" {
  creation_token = "harmeet-aiops-demo"
  encrypted      = true
  kms_key_id     = aws_kms_key.efs_cmk.arn

  tags = {
    Name        = "harmeet-sandbox-efs"
    Environment = "Dev"
  }
}

# Backup policy explicitly enabled for data resilience
resource "aws_efs_backup_policy" "policy" {
  file_system_id = aws_efs_file_system.demo_efs.id

  backup_policy {
    status = "ENABLED"
  }
}