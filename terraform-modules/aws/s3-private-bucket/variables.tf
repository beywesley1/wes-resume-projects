#------------------------------------------------------------------------------
# S3 Private Bucket Variables
#------------------------------------------------------------------------------

variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

variable "attach_cloudfront_policy" {
  description = "Attach a bucket policy that lets one CloudFront distribution read objects. A plain bool, so Terraform knows at plan time whether the policy exists even when the distribution is created in the same run"
  type        = bool
  default     = false
}

variable "cloudfront_distribution_arn" {
  description = "ARN of the one CloudFront distribution allowed to read objects. Required when attach_cloudfront_policy is true"
  type        = string
  default     = null
}

variable "noncurrent_version_expiration_days" {
  description = "Days after which noncurrent object versions expire. When null, no lifecycle rule is created"
  type        = number
  default     = null

  validation {
    condition     = var.noncurrent_version_expiration_days == null || try(var.noncurrent_version_expiration_days >= 1, false)
    error_message = "noncurrent_version_expiration_days must be at least 1."
  }
}

variable "abort_incomplete_multipart_upload_days" {
  description = "Days after which unfinished multipart uploads are aborted. Only used when the lifecycle rule is created"
  type        = number
  default     = 7

  validation {
    condition     = var.abort_incomplete_multipart_upload_days >= 1
    error_message = "abort_incomplete_multipart_upload_days must be at least 1."
  }
}

variable "tags" {
  description = "A mapping of tags to assign to the bucket"
  type        = map(string)
  default     = {}
}
