variable "resource_group_name" {
  description = "Resource group for terraform state"
  type        = string
}

variable "location" {
    description = "Azure region"
    type = string
}

variable "storage_accounts" {
    description = "storage accounts per environment"
    type = map(object({
        name = string
    }))
}