output "s3_bucket_name" {
  description = "Nombre del bucket S3"
  value       = aws_s3_bucket.storage.bucket
}

output "s3_bucket_arn" {
  description = "ARN del bucket S3"
  value       = aws_s3_bucket.storage.arn
}
