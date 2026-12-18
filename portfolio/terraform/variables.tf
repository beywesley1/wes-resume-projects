# =============================================================================
# VARIABLES
# =============================================================================

# -----------------------------------------------------------------------------
# AWS Configuration
# -----------------------------------------------------------------------------

variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

# -----------------------------------------------------------------------------
# Domain Configuration
# -----------------------------------------------------------------------------

variable "domain_name" {
  description = "Domain name for the website"
  type        = string
  default     = "beyops.com"
}

variable "create_www_redirect" {
  description = "Create www subdomain redirect to apex"
  type        = bool
  default     = true
}

# -----------------------------------------------------------------------------
# Cloudflare Configuration
# -----------------------------------------------------------------------------

variable "cloudflare_zone_id" {
  description = "Cloudflare Zone ID for the domain"
  type        = string
  # Set this in Terraform Cloud as a variable
}

variable "email_forward_to" {
  description = "Inbox that mail to the addresses in email.tf is forwarded to. Must already be a verified destination address in the Cloudflare account"
  type        = string
  # Set in terraform.tfvars (ignored by git) so the inbox stays out of the repo
}

# -----------------------------------------------------------------------------
# GitHub Configuration
# -----------------------------------------------------------------------------

variable "github_repository" {
  description = "The part of the GitHub OIDC subject between \"repo:\" and \":ref:\". Normally \"owner/name\", or \"owner@owner-id/name@repo-id\" for repositories that use immutable subject claims. Run `gh api repos/OWNER/NAME/actions/oidc/customization/sub` to see which one the repository uses"
  type        = string
  default     = "beywesley1/wes-resume-projects"
}
