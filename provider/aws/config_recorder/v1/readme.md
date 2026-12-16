# AWS Config Recorder Module - v1

Turns on AWS Config in the provider's region: configuration recorder, delivery channel to S3, and
recorder status. Security Hub needs a recorder in each region it checks.

Create the bucket, its policy and the role with the `s3_bucket`, `s3_bucket_policy`, `iam_role`,
`iam_policy` and `iam_role_policy_attachment` modules. The role needs the AWS managed policy
`service-role/AWS_ConfigRole`, plus `s3:PutObject` and `s3:GetBucketAcl` on the bucket, and
`kms:GenerateDataKey` when the bucket uses SSE-KMS.

*Example*
```hcl
module "example_config_recorder" {
  source         = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/config_recorder/v1"
  role_arn       = module.example_config_role.iam_role_arn
  s3_bucket_name = module.example_config_s3_bucket.s3_bucket_bucket
  s3_kms_key_arn = module.example_kms_key.kms_key_arn

  # Network interfaces change with every node and pod; one record a day is enough for them
  recording_mode_overrides = [{
    description         = "High-churn network interfaces"
    recording_frequency = "DAILY"
    resource_types      = ["AWS::EC2::NetworkInterface"]
  }]
}
```

A region that already has a recorder (each region allows one) must be imported, not created:
`terraform import 'module.example_config_recorder.aws_config_configuration_recorder.main' default`.
