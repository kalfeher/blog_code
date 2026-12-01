variable "prefix" {
  description = "A prefix to be used for naming resources."
  type        = string
}
variable "azure_service_principal_display_name" {
  description = "A display name for the <entra-service-principal>."
  type        = string
}
variable "azure_service_principal_certificate_path" {
  description = "The file path to the service principal certificate."
  type        = string
}
