# =============================================================================
# TERRAFORM AND PROVIDER VERSIONS
# =============================================================================

terraform {
  required_version = ">= 1.10.0"

  required_providers {
    # AWS provider for the Entra ID SAML provider and IAM role
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

    # Cloudflare provider for the azure.beyops.com DNS record
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }

    # Azure AD provider for Microsoft Entra ID
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 2.47"
    }

    # Azure RM provider for Azure Static Web App
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }

    # Time provider for waiting for DNS propagation
    time = {
      source  = "hashicorp/time"
      version = "~> 0.9"
    }
  }

  # State lives in S3, one key per project. use_lockfile keeps the lock in the
  # bucket itself, so no DynamoDB table is needed (requires Terraform 1.10+).
  backend "s3" {
    bucket       = "beycloud-terraform-state"
    key          = "beyops-azure-entra/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
