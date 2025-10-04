resource "random_string" "admin_password" {
  length  = 8
  special = false
}

# https://registry.terraform.io/providers/hashicorp/hcp/0.53.0/docs/resources/boundary_cluster
# Create a Boundary Cluster in HCP
resource "hcp_boundary_cluster" "boundary_demo" {
  project_id = var.hcp_project_id
  cluster_id = var.boundary_cluster_id
  username   = var.boundary_user
  password   = random_string.admin_password.result
  tier       = var.tier
}