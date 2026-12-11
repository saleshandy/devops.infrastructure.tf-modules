variable "bucket" {
  type        = string
  description = "Name of the bucket"
}

variable "status" {
  type        = string
  description = "Enabled or Suspended. Versioning can't be fully turned off once enabled, only suspended"
  default     = "Enabled"

  validation {
    condition     = contains(["Enabled", "Suspended"], var.status)
    error_message = "status must be Enabled or Suspended."
  }
}
