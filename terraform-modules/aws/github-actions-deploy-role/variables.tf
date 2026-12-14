#------------------------------------------------------------------------------
# GitHub Actions Deploy Role Variables
#------------------------------------------------------------------------------

variable "role_name" {
  description = "Name of the IAM role. Also used as the name of its inline policy"
  type        = string
}

variable "description" {
  description = "Description of the IAM role"
  type        = string
  default     = "GitHub Actions deploy role"
}

variable "github_repository" {
  description = "The part of the OIDC subject between \"repo:\" and \":ref:\". Normally \"owner/name\", or \"owner@owner-id/name@repo-id\" for repositories that use GitHub's immutable subject claims. Run `gh api repos/OWNER/NAME/actions/oidc/customization/sub` to see which one a repository uses"
  type        = string
}

variable "branch" {
  description = "The one branch allowed to assume the role"
  type        = string
  default     = "main"
}

variable "bucket_arn" {
  description = "ARN of the S3 bucket the role may list, read, write and delete objects in"
  type        = string
}

variable "distribution_arn" {
  description = "ARN of the CloudFront distribution the role may invalidate"
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the role"
  type        = map(string)
  default     = {}
}
