# cloudfront-s3-site

Terraform module for a CloudFront distribution that serves one private S3 bucket through an origin access control (OAC). HTTPS only, SNI certificate, no geo restriction.

Pair it with `s3-private-bucket` (bucket and bucket policy) and `acm-certificate-cloudflare` (certificate).

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.3 |
| aws | >= 5.0 |

## Usage

```hcl
module "cdn" {
  source = "../../terraform-modules/aws/cloudfront-s3-site"

  aliases             = ["example.com", "www.example.com"]
  acm_certificate_arn = module.certificate.validated_certificate_arn
  origin_domain_name  = module.website_bucket.bucket_regional_domain_name
  origin_id           = "S3-example.com"
  comment             = "example.com website"
  oac_name            = "example.com-oac"
  oac_description     = "OAC for example.com"

  # Single-page app: serve index.html for missing files
  custom_error_responses = [
    { error_code = 403, response_code = 200, response_page_path = "/index.html" },
    { error_code = 404, response_code = 200, response_page_path = "/index.html" },
  ]
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| aliases | Domain names (CNAMEs) the distribution answers to | `list(string)` | n/a | yes |
| acm_certificate_arn | ARN of the ACM certificate (us-east-1) for the aliases. Pass the validated certificate ARN so the distribution waits for validation | `string` | n/a | yes |
| origin_domain_name | Regional domain name of the S3 origin bucket | `string` | n/a | yes |
| origin_id | Unique ID for the S3 origin inside the distribution | `string` | n/a | yes |
| comment | Comment shown on the distribution | `string` | n/a | yes |
| custom_error_responses | Custom error responses. Unset optional fields are left to the provider defaults | `list(object)` | n/a | yes |
| oac_name | Name of the origin access control | `string` | n/a | yes |
| oac_description | Description of the origin access control | `string` | n/a | yes |
| enabled | Whether the distribution accepts requests | `bool` | `true` | no |
| price_class | CloudFront price class | `string` | `"PriceClass_100"` | no |
| default_root_object | Object returned for requests to the root URL | `string` | `"index.html"` | no |
| minimum_protocol_version | Minimum TLS security policy for viewers | `string` | `"TLSv1.2_2021"` | no |
| cache_policy_id | ID of the cache policy. Defaults to the managed CachingOptimized policy | `string` | `"658327ea-f89d-4fab-a63d-7e88639e58f6"` | no |
| response_headers_policy_id | ID of a response headers policy. When null, none is attached | `string` | `null` | no |
| tags | A mapping of tags to assign to the distribution | `map(string)` | `{}` | no |

Each `custom_error_responses` item has `error_code` (required), plus optional `response_code`, `response_page_path` and `error_caching_min_ttl`.

## Outputs

| Name | Description |
|------|-------------|
| id | The ID of the distribution (for cache invalidation) |
| arn | The ARN of the distribution |
| domain_name | The CloudFront domain name of the distribution |
| hosted_zone_id | The Route 53 zone ID for CloudFront alias records |
| oac_id | The ID of the origin access control |
