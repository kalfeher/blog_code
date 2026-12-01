output "service_principal_id" {
  value = azuread_service_principal.sp.id
}
output "service_principal_client_id" {
  value = azuread_service_principal.sp.client_id
}
output "service_principal_application_id" {
  value = azuread_application.application.client_id
}
output "client_id" {
  value       = azuread_application.application.client_id
  description = "The Application (Client) ID of the Service Principal"
}

output "tenant_id" {
  value       = data.azurerm_subscription.primary.tenant_id
  description = "The Tenant ID where the Service Principal resides"
}

output "public_cert_pem" {
  value       = tls_self_signed_cert.sp_cert.cert_pem
  description = "The Public Certificate PEM attached to Entra ID"
}
output "public_cert_path" {
  value       = local_file.public_cert.filename
  description = "The file path to the Public Certificate PEM attached to Entra ID"
}