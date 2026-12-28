variable "github_owner" {
  description = "GitHub username or organization name"
  type        = string
  default     = "HelenZalizniuk"
}

variable "github_token" {
  description = "GitHub Personal Access Token (repo scope) for creating the repository and bootstrapping Flux"
  type        = string
  sensitive   = true
}

variable "flux_repository_name" {
  description = "Name of the GitOps repository where Flux stores cluster manifests"
  type        = string
  default     = "gitops-clusters"
}

variable "flux_repository_visibility" {
  description = "Visibility of the GitOps repository (public or private)"
  type        = string
  default     = "public"
}

variable "flux_cluster_path" {
  description = "Path inside the GitOps repository for this cluster's manifests"
  type        = string
  default     = "clusters/local-kind"
}

variable "cluster_name" {
  description = "Name of the local kind Kubernetes cluster"
  type        = string
  default     = "gitops-local"
}
