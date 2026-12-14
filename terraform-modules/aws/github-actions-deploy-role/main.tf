# GitHub Actions signs in with a short-lived token (OIDC) and assumes this
# role, so no long-lived AWS keys are stored in GitHub.

# The account must already have the GitHub OIDC provider. An account can hold
# only one provider per URL, so it is looked up here, never created.
data "aws_iam_openid_connect_provider" "github" {
  url = "https://token.actions.githubusercontent.com"
}

# Only the one branch of the one repository can assume the role
resource "aws_iam_role" "this" {
  name        = var.role_name
  description = var.description
  tags        = var.tags

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AllowGitHubActionsBranch"
        Effect = "Allow"
        Principal = {
          Federated = data.aws_iam_openid_connect_provider.github.arn
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
            "token.actions.githubusercontent.com:sub" = "repo:${var.github_repository}:ref:refs/heads/${var.branch}"
          }
        }
      }
    ]
  })
}

# Sync files to the one bucket and clear the one distribution's cache
resource "aws_iam_role_policy" "this" {
  name = var.role_name
  role = aws_iam_role.this.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "ListWebsiteBucket"
        Effect   = "Allow"
        Action   = "s3:ListBucket"
        Resource = var.bucket_arn
      },
      {
        Sid    = "ReadWriteWebsiteObjects"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
        ]
        Resource = "${var.bucket_arn}/*"
      },
      {
        # GetInvalidation is what "aws cloudfront wait invalidation-completed" calls
        Sid    = "InvalidateWebsiteCache"
        Effect = "Allow"
        Action = [
          "cloudfront:CreateInvalidation",
          "cloudfront:GetInvalidation",
        ]
        Resource = var.distribution_arn
      }
    ]
  })
}
