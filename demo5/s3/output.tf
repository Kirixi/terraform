output "bucket_arn" {
  description = "Bucket arn for devs"
  value       = aws_s3_bucket.test_bucket.arn
}
