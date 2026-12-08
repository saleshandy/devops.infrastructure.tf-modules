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
    noncurrent_version_expiration_days     = optional(number)
    abort_incomplete_multipart_upload_days = optional(number, 7)
  }))
  description = "Lifecycle rules. prefix \"\" applies to the whole bucket; storage_class is e.g. STANDARD_IA, GLACIER_IR, GLACIER, DEEP_ARCHIVE"
}
