#------------------------------------------------------------------------------
# GitHub Actions Deploy Role Outputs
#------------------------------------------------------------------------------

output "role_arn" {
  description = "The ARN of the deploy role, for the workflow's role-to-assume"
  value       = aws_iam_role.this.arn
}

output "role_name" {
  description = "The name of the deploy role"
  value       = aws_iam_role.this.name
}
