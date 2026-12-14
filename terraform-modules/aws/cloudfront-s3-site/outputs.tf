#------------------------------------------------------------------------------
# CloudFront S3 Site Outputs
#------------------------------------------------------------------------------

output "id" {
  description = "The ID of the distribution (for cache invalidation)"
  value       = aws_cloudfront_distribution.this.id
}

output "arn" {
  description = "The ARN of the distribution"
  value       = aws_cloudfront_distribution.this.arn
}

output "domain_name" {
  description = "The CloudFront domain name of the distribution"
  value       = aws_cloudfront_distribution.this.domain_name
}

output "hosted_zone_id" {
  description = "The Route 53 zone ID for CloudFront alias records"
  value       = aws_cloudfront_distribution.this.hosted_zone_id
}

output "oac_id" {
  description = "The ID of the origin access control"
  value       = aws_cloudfront_origin_access_control.this.id
}
