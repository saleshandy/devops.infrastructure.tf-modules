variable "role" {
  type        = string
  description = "Name of the IAM role the policies are attached to"
}

variable "policy_arns" {
  type        = map(string)
  description = "Policies to attach, keyed by a stable name, e.g. { eks_worker_node = \"arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy\" }. Keys must be known at plan time; values may be ARNs of policies created in the same apply"
}
