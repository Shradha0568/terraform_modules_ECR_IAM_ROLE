output "ecr_repository_url" {
  description = "ECR repository URL"
  value       = aws_ecr_repository.this.repository_url
}

output "iam_role_name" {
  description = "IAM role name"
  value       = aws_iam_role.this.name
}
