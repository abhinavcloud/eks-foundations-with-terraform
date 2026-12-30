output "team_iam_role_arns" {
  value = {
    for name, role in aws_iam_role.team_role : name => role.arn
  }
  description = "Team Role ARNs by team name"
}