output "cluster_name" {
  description = "Name of the created kind cluster"
  value       = kind_cluster.this.name
}

output "flux_repository_url" {
  description = "URL of the GitOps repository synced by Flux"
  value       = github_repository.flux.html_url
}

output "flux_cluster_path" {
  description = "Path in the GitOps repository managed by Flux"
  value       = var.flux_cluster_path
}
