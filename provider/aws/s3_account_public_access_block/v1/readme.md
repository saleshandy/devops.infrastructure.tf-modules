# AWS S3 Account Public Access Block Module - v1

Turns on S3 Block Public Access for the whole account. All four settings default to on, so every
bucket stays private even if a bucket policy or ACL tries to open it, including buckets created
later or outside Terraform.

*Example*
```hcl
module "example_s3_account_public_access_block" {
  source = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/s3_account_public_access_block/v1"
}
```

One setting per account, so declare it in one repo only. Policies that grant access to a named
AWS account or an AWS service principal are not public and keep working.
