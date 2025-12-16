variable "resource-group-name" {
  description = "The name of the resource group"
  type        = string
  default     = "azure-tf-rg"
}

variable "location" {
  description = "The location where the resources are deployed"
  type        = string
  default     = "westeurope"
}

variable "v-net-name" {
  description = "The name of the virtual network in Azure"
  type        = string
  default     = "azure-tf-vnet"
}

variable "subnet-name" {
  description = "The name of the subnet inside the v-net"
  type        = string
  default     = "azure-tf-subnet"
}

variable "sg-name" {
  description = "The name of the security group"
  type        = string
  default     = "azure-tf-sg"
}
