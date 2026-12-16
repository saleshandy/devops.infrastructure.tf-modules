data "aws_partition" "current" {}
data "aws_region" "current" {}

# Security Hub CSPM in the provider's region; needs an AWS Config recorder in the same region
resource "aws_securityhub_account" "main" {
  enable_default_standards  = false
  auto_enable_controls      = var.auto_enable_controls
  control_finding_generator = var.control_finding_generator
}

# Standards are subscribed here, not through enable_default_standards, so they show in code
resource "aws_securityhub_standards_subscription" "main" {
  for_each = toset(var.standards)

  standards_arn = "arn:${data.aws_partition.current.partition}:securityhub:${data.aws_region.current.region}::${each.value}"

  depends_on = [aws_securityhub_account.main]
}
