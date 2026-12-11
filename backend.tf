terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "PASTE_YOUR_STORAGE_RG_NAME"
    storage_account_name = "terraformcodeops"
    container_name       = "tfstatefile"
    key                  = "terraform.tfstate"
  }
}
