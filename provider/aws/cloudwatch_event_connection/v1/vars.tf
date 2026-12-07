variable "name" {
  type        = string
  description = "Connection name"
}

variable "description" {
  type    = string
  default = null
}

variable "authorization_type" {
  type        = string
  description = "API_KEY sends one header with every call; BASIC sends HTTP basic auth"
  default     = "API_KEY"

  validation {
    condition     = contains(["API_KEY", "BASIC"], var.authorization_type)
    error_message = "authorization_type must be API_KEY or BASIC (OAuth isn't supported in v1)."
  }
}

variable "api_key_name" {
  type        = string
  description = "API_KEY only: header name"
  default     = null
}

variable "api_key_value" {
  type        = string
  description = "API_KEY only: header value"
  default     = null
  sensitive   = true
}

variable "basic_username" {
  type    = string
  default = null
}

variable "basic_password" {
  type      = string
  default   = null
  sensitive = true
}

variable "kms_key_identifier" {
  type        = string
  description = "Customer managed KMS key for the connection secret. null uses an AWS-owned key"
  default     = null
}
