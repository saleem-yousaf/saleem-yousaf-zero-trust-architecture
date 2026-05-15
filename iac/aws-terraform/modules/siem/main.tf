resource "aws_cloudwatch_log_group" "vpc_flow_logs" {
  name              = "/${var.environment}/vpc/flowlogs"
  retention_in_days = 90
}

resource "aws_s3_bucket" "security_log_archive" {
  bucket = "replace-${var.environment}-security-log-archive"
}

resource "aws_s3_bucket_public_access_block" "security_log_archive" {
  bucket                  = aws_s3_bucket.security_log_archive.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
