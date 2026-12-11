variable "bucket" {
  type        = string
  description = "Name of the bucket"
}

variable "rules" {
  type = list(object({
    id      = string
    enabled = optional(bool, true)
    prefix  = optional(string, "")
    transitions = optional(list(object({
      days          = number
      storage_class = string
    })), [])
    expiration_days                        = optional(number)
    expired_object_delete_marker           = optional(bool, false)
    noncurrent_version_expiration_days     = optional(number)
    abort_incomplete_multipart_upload_days = optional(number, 7)
  }))
  description = "Lifecycle rules. prefix \"\" applies to the whole bucket; storage_class is e.g. STANDARD_IA, GLACIER_IR, GLACIER, DEEP_ARCHIVE. expired_object_delete_marker removes delete markers with no versions left (versioned buckets) and can't be combined with expiration_days"

  validation {
    condition     = alltrue([for r in var.rules : !(r.expiration_days != null && r.expired_object_delete_marker)])
    error_message = "A rule can set expiration_days or expired_object_delete_marker, not both."
  }
}
