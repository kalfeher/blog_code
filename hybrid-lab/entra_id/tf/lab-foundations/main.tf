## Create service principal and cert


resource "tls_self_signed_cert" "sp_cert" {
  private_key_pem = file("${var.azure_service_principal_certificate_path}/${var.prefix}-${var.azure_service_principal_display_name}-priv.pem")

  subject {
    common_name  = "entra-service-principal"
    organization = "My Lab"
  }

  validity_period_hours = 8760 # Valid for 1 year
  early_renewal_hours = 720
  allowed_uses = [
    "digital_signature",
    "key_encipherment",
    "server_auth",
    "client_auth"
  ]
}

# Create Azure AD application
resource "azuread_application" "application" {
  display_name = "${var.prefix}-${var.azure_service_principal_display_name}"
}

# Assign the certificate to the application
resource "azuread_application_certificate" "service_principal_certificate" {
  application_id = azuread_application.application.id
  type                 = "AsymmetricX509Cert"
  value                = tls_self_signed_cert.sp_cert.cert_pem
  end_date              = tls_self_signed_cert.sp_cert.validity_end_time
}
# Create the service principal for the application without any app role assignments
resource "azuread_service_principal" "sp" {
  client_id                    = azuread_application.application.client_id
  app_role_assignment_required = false
}
# Assign the Reader role to the service principal at the subscription scope
resource "azurerm_role_assignment" "sp_role" {
  scope                = data.azurerm_subscription.primary.id
  role_definition_name = "Reader"
  principal_id         = azuread_service_principal.sp.object_id
}

resource "local_file" "public_cert" {
  content         = tls_self_signed_cert.sp_cert.cert_pem
  filename        = "${var.azure_service_principal_certificate_path}/${var.prefix}-${var.azure_service_principal_display_name}-cert.pem"
  file_permission = "0644"
}

