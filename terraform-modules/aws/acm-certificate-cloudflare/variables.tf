#------------------------------------------------------------------------------
# ACM Certificate (Cloudflare DNS) Variables
#------------------------------------------------------------------------------

variable "domain_name" {
  description = "Primary domain name of the certificate"
  type        = string
}

variable "subject_alternative_names" {
  description = "Additional domain names covered by the certificate"
  type        = list(string)
  default     = []
}

variable "cloudflare_zone_id" {
  description = "ID of the Cloudflare zone that hosts the validation records"
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the certificate"
  type        = map(string)
  default     = {}
}
