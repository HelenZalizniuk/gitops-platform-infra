provider "github" {
  owner = var.github_owner
  token = var.github_token
}

# 1. Create a local Kubernetes cluster using kind (Kubernetes IN Docker)
resource "kind_cluster" "this" {
  name            = var.cluster_name
  wait_for_ready  = true
  kubeconfig_path = pathexpand("~/.kube/config")
}

# 2. Generate an ED25519 SSH key pair in memory for Flux <-> GitHub authentication
resource "tls_private_key" "flux" {
  algorithm = "ED25519"
}

# 3. Create the GitOps repository on GitHub to store cluster state
resource "github_repository" "flux" {
  name       = var.flux_repository_name
  visibility = var.flux_repository_visibility
  auto_init  = true
}

# 4. Attach the public SSH key to the repository as a Deploy Key
resource "github_repository_deploy_key" "flux" {
  title      = "Flux (${var.cluster_name})"
  repository = github_repository.flux.name
  key        = tls_private_key.flux.public_key_openssh
  read_only  = false
}

# 5. Configure the Flux provider to talk to our new kind cluster and GitHub repo
provider "flux" {
  kubernetes = {
    config_path = kind_cluster.this.kubeconfig_path
  }
  git = {
    url = "ssh://git@github.com/${var.github_owner}/${github_repository.flux.name}.git"
    ssh = {
      username    = "git"
      private_key = tls_private_key.flux.private_key_pem
    }
  }
}

# 6. Bootstrap Flux into the cluster and commit its manifests to clusters/local-kind
resource "flux_bootstrap_git" "this" {
  depends_on = [github_repository_deploy_key.flux]

  path = var.flux_cluster_path
}
