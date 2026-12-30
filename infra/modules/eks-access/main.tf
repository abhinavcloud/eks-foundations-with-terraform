resource "aws_eks_access_entry" "eks-access-entries-by-team" {
  for_each      = var.team_role_arns
  cluster_name  = var.cluster_name
  principal_arn = each.value
  type          = "STANDARD"
}


resource "aws_eks_access_policy_association" "eks-access-policy-association-to-team-roles" {
  for_each = local.access_policy_associations

  cluster_name  = var.cluster_name
  principal_arn = aws_eks_access_entry.eks-access-entries-by-team[each.value.team].principal_arn

  policy_arn = each.value.policy_arn


  access_scope {
    type       = each.value.access_scope.type
    namespaces = each.value.access_scope.namespaces
  }
}






