output "default_host_name" {
  description = "SWA default hostname. Point the www CNAME (and apex ALIAS/ANAME) here."
  value       = azurerm_static_web_app.site.default_host_name
}

output "deployment_token" {
  description = "Store as the GitHub secret AZURE_STATIC_WEB_APPS_API_TOKEN: terraform output -raw deployment_token"
  value       = azurerm_static_web_app.site.api_key
  sensitive   = true
}

output "apex_txt_validation_token" {
  description = "Create a TXT record on the apex with this value to validate the apex domain."
  value       = try(azurerm_static_web_app_custom_domain.apex[0].validation_token, null)
  sensitive   = true
}
