locals {

  access_policy_associations = {

    "developer_view" = {
      "team"     = "developer"
      policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSViewPolicy"
      access_scope = {
        type       = "cluster"
        namespaces = null
      }
    }

    developer_edit = {
      "team"       = "developer"
      "policy_arn" = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSEditPolicy"
      access_scope = {
        type       = "namespace"
        namespaces = ["team-web"]
      }
    }


    "platform-admin_admin" = {
      "team"       = "platform_admin"
      "policy_arn" = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
      access_scope = {
        type       = "cluster"
        namespaces = null
      }
    }

  }

}
