# EKS access entries and access policies

- An access entry associates an IAM principal with the cluster. AWS STS verifies the signed token and identifies the principal.
- The lesson describes a missing access entry as a 401 response and a disallowed action for an authenticated identity as 403.
- EKS access policies grant Kubernetes actions. AWS provides predefined view, edit and admin policies; check their permissions and use least privilege. Kubernetes RBAC can provide custom permissions.
- Permissions are additive: EKS access policies and RBAC grants combine. A narrower grant does not override a broader one; there is no deny or most-specific-wins rule.
- Policy associations can have cluster or namespace scope. Cluster scope includes future namespaces; namespace scopes can use wildcards. EKS does not validate namespace names, so check spelling.
- In Terraform, create the access entry before the policy association. Referencing the entry's principal ARN establishes the dependency. STANDARD is the usual entry type for IAM identities.
