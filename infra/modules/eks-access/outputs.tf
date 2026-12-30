output "aws_eks_access_entry" {
  value = {
    for team_name, access_entry in aws_eks_access_entry.eks-access-entries-by-team : team_name => access_entry.access_entry_arn

  }
}



