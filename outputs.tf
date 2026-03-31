output "cluster_name" {
  value = aws_eks_cluster.main.name
}

output "region" {
  value = var.region
}

output "ecr_repository_url" {
  value = aws_ecr_repository.main.repository_url
}

output "ecr_name" {
  value = aws_ecr_repository.main.name
}

output "get_credentials_command" {
  description = "Run this after apply to configure kubectl locally for verification."
  value       = "aws eks update-kubeconfig --region ${var.region} --name ${aws_eks_cluster.main.name}"
}

output "argocd_initial_password_command" {
  description = "Run this after apply to retrieve the ArgoCD initial admin password."
  value       = "kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d"
}
