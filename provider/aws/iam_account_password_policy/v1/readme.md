# AWS IAM Account Password Policy Module - v1

Sets the account's IAM password policy. Defaults follow CIS AWS Foundations: at least 14 characters
with upper, lower, number and symbol, the last 24 passwords can't be reused, 90-day expiry, and users
may change their own password.

*Example*
```hcl
module "example_iam_account_password_policy" {
  source = "github.com/saleshandy/devops.infrastructure.tf-modules/provider/aws/iam_account_password_policy/v1"
}
```

An account has one policy, so declare it in one repo only; a second copy overwrites it on every
apply. It applies to IAM users with a console password, not to the root user, access keys or
SAML/SSO users. New rules are checked the next time a user sets a password; expiry counts from when
each current password was set. Destroying it puts the account back on the AWS default rules.
