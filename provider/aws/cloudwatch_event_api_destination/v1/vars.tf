variable "name" {
  type        = string
  description = "API destination name"
}

variable "description" {
  type    = string
  default = null
}

variable "invocation_endpoint" {
  type        = string
  description = "HTTPS URL to call. Sensitive because webhook URLs often carry their token"
  sensitive   = true
}

variable "http_method" {
  type    = string
  default = "POST"

  validation {
    condition     = contains(["GET", "HEAD", "POST", "OPTIONS", "PUT", "DELETE", "PATCH"], var.http_method)
    error_message = "http_method must be GET, HEAD, POST, OPTIONS, PUT, DELETE or PATCH."
  }
}

variable "invocation_rate_limit_per_second" {
  type        = number
  description = "Calls per second EventBridge allows; extra events wait and retry"
  default     = 300
}

variable "connection_arn" {
  type        = string
  description = "Connection from the cloudwatch_event_connection module"
}
