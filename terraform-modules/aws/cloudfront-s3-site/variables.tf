#------------------------------------------------------------------------------
# CloudFront S3 Site Variables
#------------------------------------------------------------------------------

variable "aliases" {
  description = "Domain names (CNAMEs) the distribution answers to"
  type        = list(string)

  validation {
    condition     = length(var.aliases) > 0
    error_message = "aliases must contain at least one domain name."
  }
}

variable "acm_certificate_arn" {
  description = "ARN of the ACM certificate (us-east-1) for the aliases. Pass the validated certificate ARN so the distribution waits for validation"
  type        = string
}

variable "origin_domain_name" {
  description = "Regional domain name of the S3 origin bucket"
  type        = string
}

variable "origin_id" {
  description = "Unique ID for the S3 origin inside the distribution"
  type        = string
}

variable "comment" {
  description = "Comment shown on the distribution"
  type        = string
}

variable "enabled" {
  description = "Whether the distribution accepts requests"
  type        = bool
  default     = true
}

variable "price_class" {
  description = "CloudFront price class"
  type        = string
  default     = "PriceClass_100"

  validation {
    condition     = contains(["PriceClass_All", "PriceClass_200", "PriceClass_100"], var.price_class)
    error_message = "price_class must be PriceClass_All, PriceClass_200 or PriceClass_100."
  }
}

variable "default_root_object" {
  description = "Object returned for requests to the root URL"
  type        = string
  default     = "index.html"
}

variable "minimum_protocol_version" {
  description = "Minimum TLS security policy for viewers"
  type        = string
  default     = "TLSv1.2_2021"

  validation {
    condition = contains(
      ["SSLv3", "TLSv1", "TLSv1_2016", "TLSv1.1_2016", "TLSv1.2_2018", "TLSv1.2_2019", "TLSv1.2_2021"],
      var.minimum_protocol_version
    )
    error_message = "minimum_protocol_version must be a valid CloudFront security policy, for example TLSv1.2_2021."
  }
}

variable "cache_policy_id" {
  description = "ID of the cache policy. Defaults to the managed CachingOptimized policy"
  type        = string
  default     = "658327ea-f89d-4fab-a63d-7e88639e58f6"
}

variable "response_headers_policy_id" {
  description = "ID of a response headers policy. When null, none is attached"
  type        = string
  default     = null
}

variable "custom_error_responses" {
  description = "Custom error responses. Unset optional fields are left to the provider defaults"
  type = list(object({
    error_code            = number
    response_code         = optional(number)
    response_page_path    = optional(string)
    error_caching_min_ttl = optional(number)
  }))
}

variable "oac_name" {
  description = "Name of the origin access control"
  type        = string
}

variable "oac_description" {
  description = "Description of the origin access control"
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the distribution"
  type        = map(string)
  default     = {}
}
