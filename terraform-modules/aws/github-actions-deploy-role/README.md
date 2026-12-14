# github-actions-deploy-role

Terraform module for an IAM role that GitHub Actions assumes through OIDC to deploy a static site. No long-lived AWS keys are needed.

The AWS account must already have the IAM OIDC provider for `https://token.actions.githubusercontent.com`. The module looks it up and never creates it, because an account can hold only one provider per URL.

Only the one branch of the one repository can assume the role.

The role may:

- list the one bucket
- read, write and delete objects in the one bucket
- create and read invalidations on the one CloudFront distribution

It can do nothing else.

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | >= 5.0 |

## Usage

```hcl
module "deploy_role" {
  source = "../../terraform-modules/aws/github-actions-deploy-role"

  role_name         = "example-deploy"
  github_repository = "OWNER/NAME"
  bucket_arn        = module.website_bucket.arn
  distribution_arn  = module.cdn.arn

  # Optional: a branch other than main
  branch = "main"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| role_name | Name of the IAM role. Also used as the name of its inline policy | `string` | n/a | yes |
| description | Description of the IAM role | `string` | `"GitHub Actions deploy role"` | no |
| github_repository | The part of the OIDC subject between "repo:" and ":ref:". Normally `owner/name`, or `owner@owner-id/name@repo-id` for repositories that use GitHub's immutable subject claims. Run `gh api repos/OWNER/NAME/actions/oidc/customization/sub` to see which one a repository uses | `string` | n/a | yes |
| branch | The one branch allowed to assume the role | `string` | `"main"` | no |
| bucket_arn | ARN of the S3 bucket the role may list, read, write and delete objects in | `string` | n/a | yes |
| distribution_arn | ARN of the CloudFront distribution the role may invalidate | `string` | n/a | yes |
| tags | A mapping of tags to assign to the role | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| role_arn | The ARN of the deploy role, for the workflow's role-to-assume |
| role_name | The name of the deploy role |
