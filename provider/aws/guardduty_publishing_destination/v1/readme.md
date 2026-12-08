# AWS GuardDuty Publishing Destination Module - v1

Exports every finding, and each update to it, to an S3 bucket encrypted with a KMS key.

*Example*
```hcl
module "example_guardduty_publishing_destination" {
  source          = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/guardduty_publishing_destination/v1"
  depends_on      = [module.example_findings_bucket_policy, module.example_kms_key]
  detector_id     = module.example_guardduty_detector.guardduty_detector_id
  destination_arn = module.example_findings_bucket.s3_bucket_arn
  kms_key_arn     = module.example_kms_key.kms_key_arn
}
```

The bucket policy needs `s3:GetBucketLocation` on the bucket and `s3:PutObject` on its objects for
`guardduty.amazonaws.com`, and the key policy `kms:GenerateDataKey`, all conditioned on
`aws:SourceAccount` and `aws:SourceArn` (the detector ARN).
