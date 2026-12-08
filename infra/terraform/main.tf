resource "azurerm_resource_group" "site" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

resource "azurerm_static_web_app" "site" {
  name                = var.app_name
  resource_group_name = azurerm_resource_group.site.name
  location            = azurerm_resource_group.site.location
  sku_tier            = "Free"
  sku_size            = "Free"
  tags                = var.tags
}

# www: validated by a CNAME to the SWA default hostname.
resource "azurerm_static_web_app_custom_domain" "www" {
  count             = var.enable_custom_domains ? 1 : 0
  static_web_app_id = azurerm_static_web_app.site.id
  domain_name       = "www.${var.domain}"
  validation_type   = "cname-delegation"
}

# Apex: validated by a TXT token; traffic needs an ALIAS/ANAME (or Azure DNS alias) record.
resource "azurerm_static_web_app_custom_domain" "apex" {
  count             = var.enable_custom_domains ? 1 : 0
  static_web_app_id = azurerm_static_web_app.site.id
  domain_name       = var.domain
  validation_type   = "dns-txt-token"
}
