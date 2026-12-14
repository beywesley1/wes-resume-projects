# s3-private-bucket

Terraform module for a private S3 bucket that holds static site content. Public access is fully blocked, versioning and AES256 encryption are on, ACLs are disabled, and a bucket policy can let one CloudFront distribution read the objects.

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | >= 5.0 |

## Usage

```hcl
module "website_bucket" {
  source = "../../terraform-modules/aws/s3-private-bucket"

  bucket_name                 = "example.com"
  attach_cloudfront_policy    = true
  cloudfront_distribution_arn = module.cdn.arn

  # Optional: expire old versions after 30 days
  noncurrent_version_expiration_days = 30
}
```

`attach_cloudfront_policy` is a plain bool on purpose. Whether the policy exists is then known at plan time, so the bucket and the distribution can be created in one run even though the distribution's ARN is only known after apply.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| bucket_name | Name of the S3 bucket | `string` | n/a | yes |
| attach_cloudfront_policy | Attach a bucket policy that lets one CloudFront distribution read objects | `bool` | `false` | no |
| cloudfront_distribution_arn | ARN of the one CloudFront distribution allowed to read objects. Required when attach_cloudfront_policy is true | `string` | `null` | no |
| noncurrent_version_expiration_days | Days after which noncurrent object versions expire. When null, no lifecycle rule is created | `number` | `null` | no |
| abort_incomplete_multipart_upload_days | Days after which unfinished multipart uploads are aborted. Only used when the lifecycle rule is created | `number` | `7` | no |
| tags | A mapping of tags to assign to the bucket | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | The name (ID) of the bucket |
| arn | The ARN of the bucket |
| bucket_regional_domain_name | The regional domain name of the bucket, used as a CloudFront origin |
