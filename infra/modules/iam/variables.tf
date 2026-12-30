variable "team_role" {
  description = "List of Team Roles"
  type        = list(string)
}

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