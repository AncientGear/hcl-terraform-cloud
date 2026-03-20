output "arn" {
  value = aws_s3_bucket.cerberus_bucket.arn
  description = "Return bucket ARN value"
}