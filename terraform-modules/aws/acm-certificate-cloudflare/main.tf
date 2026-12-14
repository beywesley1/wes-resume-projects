# CloudFront only accepts certificates from us-east-1, so the caller passes
# that provider: providers = { aws = aws.us_east_1 }
resource "aws_acm_certificate" "this" {
  domain_name               = var.domain_name
  validation_method         = "DNS"
  subject_alternative_names = var.subject_alternative_names
  tags                      = var.tags

  lifecycle {
    create_before_destroy = true
  }
}

# Looked up only for the zone's name, which is needed to shorten record names below
data "cloudflare_zone" "this" {
  zone_id = var.cloudflare_zone_id
}

# ACM hands back full names with a trailing dot ("_abc.example.com.").
# Cloudflare stores names relative to the zone ("_abc") and values without the
# trailing dot, so both are trimmed here. Without this, every plan after an
# import wants to replace the records.
resource "cloudflare_record" "validation" {
  for_each = {
    for dvo in aws_acm_certificate.this.domain_validation_options : dvo.domain_name => {
      name   = trimsuffix(dvo.resource_record_name, ".${data.cloudflare_zone.this.name}.")
      record = trimsuffix(dvo.resource_record_value, ".")
      type   = dvo.resource_record_type
    }
  }

  zone_id = var.cloudflare_zone_id
  name    = each.value.name
  content = each.value.record
  type    = each.value.type
  ttl     = 60
  proxied = false # Must be false for ACM validation
}

resource "aws_acm_certificate_validation" "this" {
  certificate_arn = aws_acm_certificate.this.arn

  # Wait for Cloudflare DNS records to propagate
  depends_on = [cloudflare_record.validation]
}
