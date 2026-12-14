# =============================================================================
# OUTPUTS
# =============================================================================

# -----------------------------------------------------------------------------
# Entra ID SSO Outputs
# -----------------------------------------------------------------------------

output "entra_tenant_id" {
  description = "Microsoft Entra ID Tenant ID"
  value       = data.azuread_client_config.current.tenant_id
}

output "entra_app_id" {
  description = "Entra ID Application (Client) ID"
  value       = var.enable_entra_sso ? data.azuread_application.aws_sso[0].client_id : null
}

output "entra_sso_provider_arn" {
  description = "ARN of the SAML Identity Provider"
  value       = var.enable_entra_sso ? aws_iam_saml_provider.entra_id[0].arn : null
}

output "entra_sso_role_arn" {
  description = "ARN of the IAM Role for federated users"
  value       = var.enable_entra_sso ? aws_iam_role.entra_sso_role[0].arn : null
}

output "entra_claims_value" {
  description = "Value for the Role attribute in Entra ID (Provider ARN,Role ARN)"
  value       = var.enable_entra_sso ? "${aws_iam_saml_provider.entra_id[0].arn},${aws_iam_role.entra_sso_role[0].arn}" : null
}

output "entra_sso_login_url" {
  description = "URL for users to initiate SSO login to AWS"
  value       = var.enable_entra_sso ? "https://myapps.microsoft.com/signin/${data.azuread_application.aws_sso[0].client_id}?tenantId=${data.azuread_client_config.current.tenant_id}" : null
}

# -----------------------------------------------------------------------------
# Azure Static Web App Outputs (azure.beyops.com)
# -----------------------------------------------------------------------------

output "azure_site_url" {
  description = "Azure Static Web App URL"
  value       = var.enable_azure_site ? "https://azure.${var.domain_name}" : null
}

output "azure_site_default_hostname" {
  description = "Azure Static Web App default hostname"
  value       = var.enable_azure_site ? azurerm_static_web_app.azure_site[0].default_host_name : null
}

output "azure_site_api_key" {
  description = "Azure Static Web App deployment token (for GitHub Actions)"
  value       = var.enable_azure_site ? azurerm_static_web_app.azure_site[0].api_key : null
  sensitive   = true
}
