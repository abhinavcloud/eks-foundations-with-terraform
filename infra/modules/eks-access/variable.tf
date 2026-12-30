variable "cluster_name" {
  description = "EKS Cluster Name"
  type        = string
}

variable "tags" {
  description = "Default Tags"
  type        = map(string)
}

variable "cluster_arn" {
  description = "EKS Cluster ARN"
  type        = string
}

variable "team_role_arns" {
  description = "ARNs of the team roles"
  type        = map(string)
}