output "cloudtrail_arn" {
  value = aws_cloudtrail.main.arn
}

output "cloudtrail_name" {
  value = aws_cloudtrail.main.name
}

output "cloudtrail_home_region" {
  value = aws_cloudtrail.main.home_region
}
