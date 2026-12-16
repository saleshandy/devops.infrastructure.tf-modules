# AWS IAM Access Analyzer Module - v1

Creates an external access analyzer in the provider's region. It lists S3 buckets, IAM roles, KMS
keys, snapshots and other resources that can be reached from outside the account (or organization).
External access analysis is free; unused access analyzers are paid and not covered here.

*Example*
```hcl
module "example_access_analyzer" {
  source        = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/accessanalyzer_analyzer/v1"
  analyzer_name = "example-account-analyzer"

  tags = {
    Name : "example-account-analyzer",
    Author : "Terraform",
  }
}
```
