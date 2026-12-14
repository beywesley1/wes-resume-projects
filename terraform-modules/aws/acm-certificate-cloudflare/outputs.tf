#------------------------------------------------------------------------------
# ACM Certificate (Cloudflare DNS) Outputs
#------------------------------------------------------------------------------

output "validated_certificate_arn" {
  description = "The certificate ARN, available only once validation has finished"
  value       = aws_acm_certificate_validation.this.certificate_arn
}

output "certificate_arn" {
  description = "The certificate ARN, available before validation finishes"
  value       = aws_acm_certificate.this.arn
}
