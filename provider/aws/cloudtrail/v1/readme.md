# AWS CloudTrail Module - v1

One trail logging management events (data events are not covered by v1). Defaults are the audit
baseline: every region, global services, and signed digest files for log file validation.

*Example*
```hcl
module "example_cloudtrail" {
  source         = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/cloudtrail/v1"
  depends_on     = [module.example_cloudtrail_bucket_policy]
  name           = "example"
  s3_bucket_name = module.example_cloudtrail_bucket.s3_bucket_bucket
  kms_key_arn    = module.example_kms_key.kms_key_arn

  tags = {
    Name : "example",
    Author : "Terraform",
  }
}
```

The bucket policy needs `s3:GetBucketAcl` on the bucket and `s3:PutObject` on
`<prefix>/AWSLogs/<account-id>/*` for `cloudtrail.amazonaws.com`, both conditioned on the trail ARN
through `aws:SourceArn`; build that ARN from the name rather than this module's output, which would
be a cycle.
