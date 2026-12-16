# AWS Security Hub Account Module - v1

Turns on Security Hub CSPM in the provider's region and subscribes to the standards listed. The
default subscribes to AWS Foundational Security Best Practices only. Controls are evaluated through
AWS Config, so create a recorder in the same region first (see `config_recorder`) and pass it in
`depends_on`.

*Example*
```hcl
module "example_securityhub" {
  source     = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/securityhub_account/v1"
  depends_on = [module.example_config_recorder]

  standards = [
    "standards/aws-foundational-security-best-practices/v/1.0.0",
  ]
}
```

A region where Security Hub is already on must be imported, not created:
`terraform import 'module.example_securityhub.aws_securityhub_account.main' <account-id>`.
