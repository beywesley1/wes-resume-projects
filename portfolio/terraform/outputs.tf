# =============================================================================
# OUTPUTS
# =============================================================================

# -----------------------------------------------------------------------------
# Website Outputs
# -----------------------------------------------------------------------------

output "website_url" {
  description = "Website URL"
  value       = "https://${var.domain_name}"
}

output "s3_bucket_name" {
  description = "S3 bucket name for uploading content"
  value       = module.website_bucket.id
}

# -----------------------------------------------------------------------------
# CloudFront Outputs
# -----------------------------------------------------------------------------

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID (for cache invalidation)"
  value       = module.cdn.id
}

output "cloudfront_domain_name" {
  description = "CloudFront distribution domain name"
  value       = module.cdn.domain_name
}

# -----------------------------------------------------------------------------
# Deployment Helper
# -----------------------------------------------------------------------------

output "deploy_command" {
  description = "Command to deploy website content"
  value       = <<-EOT

    # Build and deploy:
    cd ../
    npm run build
    aws s3 sync dist/ s3://${module.website_bucket.id} --delete
    aws cloudfront create-invalidation --distribution-id ${module.cdn.id} --paths "/*"

  EOT
}

# -----------------------------------------------------------------------------
# GitHub Actions Outputs
# -----------------------------------------------------------------------------

output "deploy_role_arn" {
  description = "ARN of the deploy role. Store it in the repository secret AWS_DEPLOY_ROLE_ARN"
  value       = module.deploy_role.role_arn
}
