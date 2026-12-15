variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group"
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "Central India"
}

variable "storage_account_name" {
  type        = string
  description = "Globally unique Storage Account name (lowercase alphanumeric, 3-24 chars)"
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}
