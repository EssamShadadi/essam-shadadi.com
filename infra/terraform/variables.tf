variable "subscription_id" {
  description = "Azure subscription ID to deploy into."
  type        = string
}

variable "location" {
  description = "Region for the Static Web App resource. Free tier supports: westus2, centralus, eastus2, westeurope, eastasia."
  type        = string
  default     = "westeurope"
}

variable "resource_group_name" {
  type    = string
  default = "rg-portfolio-prod-weu"
}

variable "app_name" {
  type    = string
  default = "swa-essam-shadadi-prod"
}

variable "domain" {
  description = "Apex domain of the site."
  type        = string
  default     = "essam-shadadi.com"
}

variable "enable_custom_domains" {
  description = "Set to true once the DNS records shown in the outputs exist at your DNS provider."
  type        = bool
  default     = false
}

variable "tags" {
  type = map(string)
  default = {
    workload    = "portfolio"
    environment = "prod"
    managed_by  = "terraform"
  }
}
