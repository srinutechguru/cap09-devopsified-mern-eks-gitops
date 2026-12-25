output "created_namespaces" {
  description = "List of Terraform-managed Kubernetes namespaces for cap09-devopsified-mern-eks-gitops"
  value       = [for ns in kubernetes_namespace.cap09_envs : ns.metadata[0].name]
}
