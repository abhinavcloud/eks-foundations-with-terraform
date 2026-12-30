data "aws_iam_policy_document" "identity_trust_policy_document" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"]
    }

  }
}

resource "aws_iam_role" "team_role" {
  for_each           = toset(var.team_role)
  name               = "${var.cluster_name}-${each.value}"
  assume_role_policy = data.aws_iam_policy_document.identity_trust_policy_document.json
  tags               = var.tags
}

data "aws_iam_policy_document" "describe_eks_cluster_policy_document" {
  statement {
    effect    = "Allow"
    actions   = ["eks:DescribeCluster"]
    resources = [var.cluster_arn]
  }


}

resource "aws_iam_policy" "describe_eks_cluster_policy" {
  name   = "${var.cluster_name}-describe-eks-cluster-policy"
  policy = data.aws_iam_policy_document.describe_eks_cluster_policy_document.json
}

resource "aws_iam_role_policy_attachment" "eks_describe_cluster_policy_team_role_attachment" {
  for_each   = aws_iam_role.team_role
  policy_arn = aws_iam_policy.describe_eks_cluster_policy.arn
  role       = each.value.name
}
