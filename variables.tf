variable "yourname" {
  type = string
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "kubernetes_version" {
  type    = string
  default = "1.29"
}

variable "node_count" {
  type    = number
  default = 2
}

variable "github_repo_url" {
  description = "HTTPS URL of your terraform-eks-gitops GitHub repository."
  type        = string
}

variable "github_pat" {
  description = "GitHub Personal Access Token with repo read scope — used by ArgoCD to pull manifests."
  type        = string
  sensitive   = true
}

variable "tags" {
  type = map(string)
  default = {
    project    = "eks-gitops"
    managed_by = "terraform"
  }
}
