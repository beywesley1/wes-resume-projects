# =============================================================================
# CLOUDFLARE DNS RECORDS
# =============================================================================

# -----------------------------------------------------------------------------
# Website DNS Records
# -----------------------------------------------------------------------------
# ACM validation records live in module.certificate

# Apex domain (beyops.com) -> CloudFront
resource "cloudflare_record" "apex" {
  zone_id = var.cloudflare_zone_id
  name    = var.domain_name # Cloudflare stores the apex as the zone name, not "@"
  content = module.cdn.domain_name
  type    = "CNAME"
  ttl     = 1     # Auto TTL
  proxied = false # Must be false to use CloudFront SSL
  comment = "Portfolio website - CloudFront distribution"
}

# WWW subdomain -> CloudFront
resource "cloudflare_record" "www" {
  count   = var.create_www_redirect ? 1 : 0
  zone_id = var.cloudflare_zone_id
  name    = "www"
  content = module.cdn.domain_name
  type    = "CNAME"
  ttl     = 1     # Auto TTL
  proxied = false # Must be false to use CloudFront SSL
  comment = "Portfolio website - WWW redirect"
}
