output "default_hostnames" {
  value = {
    for k, app in azurerm_linux_web_app.as :
    k => app.default_hostname
  }
}

output "principal_ids" {
  description = "System-assigned managed identity principal IDs"

  value = {
    for k, app in azurerm_linux_web_app.as :
    k => app.identity[0].principal_id
    if length(app.identity) > 0
  }
}

