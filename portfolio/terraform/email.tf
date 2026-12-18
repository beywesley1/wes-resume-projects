# =============================================================================
# EMAIL ROUTING (wes@beyops.com -> destination inbox)
#
# Written for the Cloudflare provider v4 (matcher/action blocks).
#
# Two things are done once in the Cloudflare dashboard, not here:
#
#   1. Turning Email Routing on for the zone (Email > Email Routing). Cloudflare
#      then adds the MX, SPF and DKIM records itself and locks them, so they
#      are not declared in cloudflare-dns.tf.
#   2. The destination inbox. It is an account-level object (Email Routing >
#      Destination addresses), verified once by clicking the link Cloudflare
#      emails to it. Keeping it out of this root means the API token needs no
#      account-level permission, and destroying this site can never remove an
#      address another zone forwards to.
# =============================================================================

locals {
  # One routing rule per local-part key (for example "wes" becomes wes@<domain>)
  email_routing_rules = {
    wes = { name = "wes@ to personal inbox", enabled = true }
  }
}

# The wes@ rule was first created in the dashboard (2026-12-18). This block
# adopts it on the next apply; delete the block once that apply has run.
import {
  to = cloudflare_email_routing_rule.forwarding["wes"]
  id = "${var.cloudflare_zone_id}/89bde7ac6b3e4349b0c3bcc60d155af9"
}

resource "cloudflare_email_routing_rule" "forwarding" {
  for_each = local.email_routing_rules

  zone_id = var.cloudflare_zone_id
  name    = each.value.name
  enabled = each.value.enabled

  matcher {
    type  = "literal"
    field = "to"
    value = "${each.key}@${var.domain_name}"
  }

  action {
    type  = "forward"
    value = [var.email_forward_to]
  }
}

# No catch-all rule is managed here: mail to addresses that match no rule
# follows the zone's own default in Cloudflare.
