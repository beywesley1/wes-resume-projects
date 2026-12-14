# acm-certificate-cloudflare

Terraform module for an ACM certificate validated through DNS records in a Cloudflare zone. It creates the certificate, one Cloudflare validation record per domain, and waits for validation to finish.

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | >= 5.0 |
| cloudflare | >= 4.0, < 5.0 |

## Usage

CloudFront only accepts certificates from us-east-1, so pass a us-east-1 AWS provider.

```hcl
provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}

module "certificate" {
  source = "../../terraform-modules/aws/acm-certificate-cloudflare"

  providers = {
    aws = aws.us_east_1
  }

  domain_name               = "example.com"
  subject_alternative_names = ["www.example.com"]
  cloudflare_zone_id        = var.cloudflare_zone_id
}
```

The Cloudflare API token needs `Zone: Read` and `DNS: Edit` on the zone. The module reads the zone's name so it can write validation record names the way Cloudflare stores them (relative to the zone, no trailing dot), which keeps plans clean after an import.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| domain_name | Primary domain name of the certificate | `string` | n/a | yes |
| subject_alternative_names | Additional domain names covered by the certificate | `list(string)` | `[]` | no |
| cloudflare_zone_id | ID of the Cloudflare zone that hosts the validation records | `string` | n/a | yes |
| tags | A mapping of tags to assign to the certificate | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| validated_certificate_arn | The certificate ARN, available only once validation has finished |
| certificate_arn | The certificate ARN, available before validation finishes |
