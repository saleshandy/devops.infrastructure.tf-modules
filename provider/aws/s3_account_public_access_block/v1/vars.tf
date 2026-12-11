variable "block_public_acls" {
  type        = bool
  description = "Reject new public ACLs on buckets and objects"
  default     = true
}

variable "ignore_public_acls" {
  type        = bool
  description = "Ignore public ACLs that already exist"
  default     = true
}

variable "block_public_policy" {
  type        = bool
  description = "Reject bucket policies that grant public access"
  default     = true
}

variable "restrict_public_buckets" {
  type        = bool
  description = "Limit buckets with a public policy to AWS services and this account"
  default     = true
}
