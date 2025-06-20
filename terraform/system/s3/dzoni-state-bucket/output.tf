output "s3_bucket_name" {
  description = "The name of the S3 bucket used for storing Terraform state"
  value       = aws_s3_bucket.dzoni_state_bucket.bucket
}