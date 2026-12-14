# beyops.com - Azure mirror site and Entra ID SSO

This root manages the Azure side of beyops.com, kept separate from the AWS site in `../terraform` so the AWS site can be planned without the Azure CLI.

- Azure Static Web App mirror at azure.beyops.com (resource group, static web app, custom domain)
- Cloudflare CNAME record `azure` pointing at the static web app
- Microsoft Entra ID SSO for the AWS console (IAM SAML provider, IAM role, policy attachment; Entra application and service principal are read via data sources)

## Status

NOT yet initialised or imported. The live resources exist, but this root's state (`beyops-azure-entra/terraform.tfstate` in the `beycloud-terraform-state` bucket) is empty. Do not apply before importing, or Terraform will try to create duplicates.

## Requirements to plan

- Azure CLI installed and signed in (`az login`) for the azurerm and azuread providers
- `CLOUDFLARE_API_TOKEN` set in the environment
- AWS credentials for the S3 backend and IAM
- `cloudflare_zone_id` set in `terraform.tfvars` (see `terraform.tfvars.example`)
- `entra-metadata.xml` in this folder. It is git-ignored because it carries the tenant ID. Download it from the Entra admin center: Enterprise applications > AWS Single-Account Access > Single sign-on > SAML Certificates > Federation Metadata XML.

## Live resources to import

| Resource address | Live resource |
| --- | --- |
| `azurerm_resource_group.website[0]` | Azure resource group `rg-beyops-com` |
| `azurerm_static_web_app.azure_site[0]` | Static web app `stapp-beyops-com` |
| `azurerm_static_web_app_custom_domain.azure_site[0]` | Custom domain `azure.beyops.com` |
| `cloudflare_record.azure_site[0]` | Cloudflare CNAME record `azure.beyops.com` |
| `aws_iam_saml_provider.entra_id[0]` | IAM SAML provider `EntraID-SSO` |
| `aws_iam_role.entra_sso_role[0]` | IAM role `EntraID-SSO-Admin` |
| `aws_iam_role_policy_attachment.entra_sso_admin[0]` | `AdministratorAccess` attached to `EntraID-SSO-Admin` |

`time_sleep.wait_for_dns` is a local-only resource and does not need importing.
