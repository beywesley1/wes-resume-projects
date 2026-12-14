# =============================================================================
# WEBSITE INFRASTRUCTURE (S3 + CloudFront + ACM)
# =============================================================================

locals {
  # www is optional, and every piece below must agree on the same list
  aliases = var.create_www_redirect ? [var.domain_name, "www.${var.domain_name}"] : [var.domain_name]
}

# -----------------------------------------------------------------------------
# S3 Bucket - Website Content
# -----------------------------------------------------------------------------

module "website_bucket" {
  source = "../../terraform-modules/aws/s3-private-bucket"

  bucket_name                 = var.domain_name
  attach_cloudfront_policy    = true
  cloudfront_distribution_arn = module.cdn.arn
}

# -----------------------------------------------------------------------------
# ACM Certificate (must be in us-east-1 for CloudFront)
# -----------------------------------------------------------------------------

module "certificate" {
  source = "../../terraform-modules/aws/acm-certificate-cloudflare"

  providers = {
    aws = aws.us_east_1
  }

  domain_name               = var.domain_name
  subject_alternative_names = var.create_www_redirect ? ["www.${var.domain_name}"] : []
  cloudflare_zone_id        = var.cloudflare_zone_id
}

# -----------------------------------------------------------------------------
# CloudFront Distribution
# -----------------------------------------------------------------------------

module "cdn" {
  source = "../../terraform-modules/aws/cloudfront-s3-site"

  aliases             = local.aliases
  acm_certificate_arn = module.certificate.validated_certificate_arn
  origin_domain_name  = module.website_bucket.bucket_regional_domain_name
  origin_id           = "S3-${var.domain_name}"
  comment             = "${var.domain_name} portfolio website"
  price_class         = "PriceClass_100" # US, Canada, Europe only - cheapest

  oac_name        = "${var.domain_name}-oac"
  oac_description = "OAC for ${var.domain_name}"

  # Handle SPA routing - return index.html for 403/404
  custom_error_responses = [
    {
      error_code         = 403
      response_code      = 200
      response_page_path = "/index.html"
    },
    {
      error_code         = 404
      response_code      = 200
      response_page_path = "/index.html"
    },
  ]
}

# -----------------------------------------------------------------------------
# Deploy Role - GitHub Actions assumes it through OIDC, no stored AWS keys
# -----------------------------------------------------------------------------

module "deploy_role" {
  source = "../../terraform-modules/aws/github-actions-deploy-role"

  role_name         = "beyops-deploy"
  description       = "GitHub Actions deploy role for ${var.domain_name}"
  github_repository = var.github_repository
  bucket_arn        = module.website_bucket.arn
  distribution_arn  = module.cdn.arn
}
