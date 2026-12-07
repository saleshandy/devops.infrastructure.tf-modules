output "policy_attachment_ids" {
  description = "Attachment IDs, keyed like var.policy_arns"
  value       = { for key, attachment in aws_iam_role_policy_attachment.main : key => attachment.id }
}
