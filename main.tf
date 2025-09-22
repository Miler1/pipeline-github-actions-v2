terraform {

  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.14.0"
    }

    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.45.0"
    }
  }

  # Geralmente utilizado para salvar as informações na nuvem nesse caso será no azure
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "milerboellterraformstate"
    container_name       = "remote-state"
    key                  = "pipeline-github/terraform.tfstate"
  }

}

provider "aws" {
  # Configuration options
  region = "sa-east-1" #South America (São Paulo)

  default_tags {
    tags = {
      owner      = "milerboell"
      managed-by = "terraform"
    }
  }
}

# azure não possui recurso de tags sendo necessario criar um arquivo locals.tf e referenciar as tags em cada recurso
provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
}

# bloco para acessar as informações do state que criou as estruturas de network 
# busca todos os valores de output no diretorio "aws-vpc" 
data "terraform_remote_state" "vpc" {
  backend = "s3"
  config = {
    bucket = "milerboell-remote-state"
    key    = "aws-vpc/terraform.tfstate"
    region = "sa-east-1"
  }
}

# bloco para acessar as informações do state que criou as estruturas de network
# busca todos os valores de output no diretorio "azure-vnet" 
data "terraform_remote_state" "vnet" {
  backend = "azurerm"
  config = {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "milerboellterraformstate"
    container_name       = "remote-state"
    key                  = "azure-vnet/terraform.tfstate"
  }
}