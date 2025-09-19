variable "super_secret_value" {
  description = "The value of the secret to be stored in AWS Secrets Manager"
  type        = string
  sensitive   = true
  # ephemeral   = true
}
