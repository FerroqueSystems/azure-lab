packer {
  required_plugins {
    azure = {
      version = ">= 1.0.0"
      source  = "github.com/hashicorp/azure"
    }
  }
}

variable "subscription_id" {}
variable "client_id" {}
variable "client_secret" {}
variable "tenant_id" {}
variable "location" { default = "eastus" }
variable "resource_group" { default = "azure-lab-images-rg" }

source "azure-arm" "windows" {
  subscription_id = var.subscription_id
  client_id       = var.client_id
  client_secret   = var.client_secret
  tenant_id       = var.tenant_id

  managed_image_resource_group_name = var.resource_group
  managed_image_name                = "citrix-image-{{timestamp}}"

  os_type  = "Windows"
  location = var.location

  vm_size = "Standard_D2s_v3"

  image_publisher = "MicrosoftWindowsServer"
  image_offer     = "WindowsServer"
  image_sku       = "2019-Datacenter"

  communicator = "winrm"
  winrm_use_ssl = false
  winrm_insecure = true

  temp_resource_group_name = "packer-temp-rg"
}

build {
  sources = ["source.azure-arm.windows"]

  provisioner "powershell" {
    inline = [
      "Write-Output 'Running basic provisioning — placeholders only'",
      "# TODO: download Citrix installers from secure blob storage and run unattended installs",
      "# Example: Invoke-WebRequest -Uri https://storage.example.com/Citrix/CitrixReceiver.msi -OutFile C:\install\CitrixReceiver.msi"
    ]
  }

  # Consider using ansible for complex post-install steps (winrm connection required)
}
