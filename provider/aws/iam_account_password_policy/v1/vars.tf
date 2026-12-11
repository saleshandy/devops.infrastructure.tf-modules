variable "minimum_password_length" {
  type        = number
  description = "Minimum characters, 6 to 128. CIS AWS Foundations asks for 14"
  default     = 14

  validation {
    condition     = var.minimum_password_length >= 6 && var.minimum_password_length <= 128
    error_message = "minimum_password_length must be between 6 and 128."
  }
}

variable "require_uppercase_characters" {
  type        = bool
  description = "Require at least one uppercase letter"
  default     = true
}

variable "require_lowercase_characters" {
  type        = bool
  description = "Require at least one lowercase letter"
  default     = true
}

variable "require_numbers" {
  type        = bool
  description = "Require at least one number"
  default     = true
}

variable "require_symbols" {
  type        = bool
  description = "Require at least one symbol"
  default     = true
}

variable "allow_users_to_change_password" {
  type        = bool
  description = "Let IAM users change their own password"
  default     = true
}

variable "password_reuse_prevention" {
  type        = number
  description = "How many previous passwords can't be reused, 1 to 24. CIS AWS Foundations asks for 24"
  default     = 24

  validation {
    condition     = var.password_reuse_prevention >= 1 && var.password_reuse_prevention <= 24
    error_message = "password_reuse_prevention must be between 1 and 24."
  }
}

variable "max_password_age" {
  type        = number
  description = "Days before a password expires, 1 to 1095. Counts from when each password was set"
  default     = 90

  validation {
    condition     = var.max_password_age >= 1 && var.max_password_age <= 1095
    error_message = "max_password_age must be between 1 and 1095."
  }
}

variable "hard_expiry" {
  type        = bool
  description = "true stops users with an expired password from setting a new one themselves; an admin must reset it"
  default     = false
}
