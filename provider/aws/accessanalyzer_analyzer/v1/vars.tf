variable "analyzer_name" {
  type        = string
  description = "Analyzer name, unique per region"
}

variable "type" {
  type        = string
  description = "ACCOUNT, or ORGANIZATION from the management or delegated administrator account"
  default     = "ACCOUNT"

  validation {
    condition     = contains(["ACCOUNT", "ORGANIZATION"], var.type)
    error_message = "type must be ACCOUNT or ORGANIZATION."
  }
}

variable "tags" {
  type = map(any)
  default = {
    Author : "Terraform"
  }
}
