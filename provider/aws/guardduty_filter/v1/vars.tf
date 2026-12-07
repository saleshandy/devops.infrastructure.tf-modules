variable "detector_id" {
  type        = string
  description = "GuardDuty detector ID in the region"
}

variable "name" {
  type        = string
  description = "Filter name, 3-64 characters (letters, digits, . - _). Changing it replaces the filter"
}

variable "description" {
  type        = string
  description = "Up to 512 characters: letters, digits, whitespace and - . : _ / ( ) [ ] { } only (no commas or semicolons)"
  default     = null

  validation {
    condition     = can(regex("^[A-Za-z0-9\\s.:_{}()\\[\\]/-]{0,512}$", var.description == null ? "" : var.description))
    error_message = "GuardDuty accepts only letters, digits, whitespace and - . : _ / ( ) [ ] { } in a filter description, up to 512 characters."
  }
}

variable "action" {
  type        = string
  description = "ARCHIVE (suppression rule) or NOOP (saved filter only)"
  default     = "ARCHIVE"

  validation {
    condition     = contains(["ARCHIVE", "NOOP"], var.action)
    error_message = "action must be ARCHIVE or NOOP."
  }
}

variable "rank" {
  type        = number
  description = "Position in the detector's filter list (1 runs first)"
}

variable "criteria" {
  type = list(object({
    field                 = string
    equals                = optional(list(string))
    not_equals            = optional(list(string))
    greater_than          = optional(string)
    greater_than_or_equal = optional(string)
    less_than             = optional(string)
    less_than_or_equal    = optional(string)
  }))
  description = "All criteria must match. Fields are finding attributes, e.g. type, severity, resource.eksClusterDetails.name"
}

variable "tags" {
  type = map(any)
  default = {
    Author : "Terraform"
  }
}
