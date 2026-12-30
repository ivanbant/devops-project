resource "github_actions_variable" "aws_role_arn" {
  repository    = "devops-project"
  variable_name = "AWS_ROLE_ARN"
  value         = aws_iam_role.github_actions.arn
}

resource "github_actions_variable" "aws_region" {
  repository    = "devops-project"
  variable_name = "AWS_REGION"
  value         = var.aws_region
}

resource "github_actions_variable" "eks_cluster_name" {
  repository    = "devops-project"
  variable_name = "EKS_CLUSTER_NAME"
  value         = module.eks.cluster_name
}