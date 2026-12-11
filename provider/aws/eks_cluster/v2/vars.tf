variable "name" {
  type        = string
  description = "Cluster name"
}

variable "role_arn" {
  type        = string
  description = "IAM role the EKS control plane assumes"
}

variable "subnet_ids" {
  type        = list(string)
  description = "Subnets for the control plane network interfaces"
}

variable "security_group_ids" {
  type        = list(string)
  description = "Extra security groups for the control plane network interfaces"
  default     = []
}

variable "endpoint_private_access" {
  type        = bool
  description = "Reach the API server from inside the VPC"
  default     = false
}

variable "endpoint_public_access" {
  type        = bool
  description = "Reach the API server from the internet"
  default     = true
}

variable "eks_version" {
  type        = string
  description = "Kubernetes version, e.g. 1.36. Empty uses the EKS default"
  default     = ""
}

variable "enabled_cluster_log_types" {
  type        = list(string)
  description = "Control plane logs to send to CloudWatch Logs: api, audit, authenticator, controllerManager, scheduler. Empty turns them all off"
  default     = []

  validation {
    condition     = alltrue([for t in var.enabled_cluster_log_types : contains(["api", "audit", "authenticator", "controllerManager", "scheduler"], t)])
    error_message = "enabled_cluster_log_types accepts only api, audit, authenticator, controllerManager and scheduler."
  }
}

variable "tags" {
  type = map(any)
  default = {
    Author : "Terraform"
  }
}
