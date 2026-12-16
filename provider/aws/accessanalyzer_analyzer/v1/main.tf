# External access analyzer: flags resources shared outside the account (or organization); free
resource "aws_accessanalyzer_analyzer" "main" {
  analyzer_name = var.analyzer_name
  type          = var.type

  tags = var.tags
}
