# AWS EKS Cluster Module - v2

EKS control plane and its IAM OIDC provider (for IRSA). Same resources, inputs and outputs as v1,
plus `enabled_cluster_log_types` for control plane logs.

Moving a cluster from v1 to v2 only changes the `source`: resource addresses are the same, so
nothing is recreated. Set `enabled_cluster_log_types` to what the cluster already has, or the plan
turns logs on or off.

*Example*
```hcl
module "example_eks_cluster" {
  source      = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/eks_cluster/v2"
  name        = "example"
  role_arn    = module.example_eks_cluster_role.iam_role_arn
  eks_version = "1.36"
  subnet_ids  = [module.example_private_subnet_az_a.subnet_id, module.example_private_subnet_az_b.subnet_id]

  endpoint_private_access = true
  endpoint_public_access  = false

  enabled_cluster_log_types = ["audit", "authenticator"]

  tags = {
    Name : "example-eks-cluster",
    Author : "Terraform",
  }
}
```

EKS writes to `/aws/eks/<name>/cluster` and creates that log group itself with no retention limit.
