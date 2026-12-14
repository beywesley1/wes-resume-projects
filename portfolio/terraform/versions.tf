# =============================================================================
# TERRAFORM AND PROVIDER VERSIONS
# =============================================================================

terraform {
  required_version = ">= 1.10.0"

  required_providers {
    # AWS provider for S3, CloudFront, ACM, IAM
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

    # Cloudflare provider for DNS management
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
  }

  # State lives in S3, one key per project. use_lockfile keeps the lock in the
  # bucket itself, so no DynamoDB table is needed (requires Terraform 1.10+).
  backend "s3" {
    bucket       = "beycloud-terraform-state"
    key          = "beyops/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
