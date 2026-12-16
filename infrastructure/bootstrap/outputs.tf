output "state_bucket_name" {
  description = "S3 bucket used for Terraform remote state"
  value       = aws_s3_bucket.terraform_state.id
}

output "state_bucket_arn" {
  description = "ARN of the Terraform state bucket"
  value       = aws_s3_bucket.terraform_state.arn
}

output "terraform_ci_role_arn" {
  description = "IAM role ARN used by GitHub Actions Terraform CI"
  value       = aws_iam_role.terraform_ci.arn
}