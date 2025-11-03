variable "location" {
  description = "Azure location"
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Resource group name to create resources in"
  type        = string
  default     = "azure-lab-rg"
}

variable "admin_username" {
  description = "Administrator username for Windows VM"
  type        = string
  default     = "azureadmin"
}

variable "admin_password" {
  description = "Administrator password for Windows VM (sensitive)"
  type        = string
  sensitive   = true
}

variable "image_id" {
  description = "Azure managed image id to use for VM(s) (created by Packer). Example: /subscriptions/.../resourceGroups/.../providers/Microsoft.Compute/images/myimage"
  type        = string
}
