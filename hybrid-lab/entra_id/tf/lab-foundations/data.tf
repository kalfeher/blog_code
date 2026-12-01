data "azuread_domains" "default" {
  # using `only_initial` will return the onmicrosoft value
  # Your primary domain will be returned by only_default
  only_default = true
}
# Fetch current context data for the primary Azure subscription
data "azurerm_subscription" "primary" {} 