######################################################
# HCP Boundary Cluster Outputs
######################################################

output "boundary_cluster_id" {
  description = "The ID of the HCP Boundary cluster"
  value       = hcp_boundary_cluster.boundary_demo.cluster_id
}

output "boundary_cluster_url" {
  description = "The URL of the HCP Boundary cluster"
  value       = hcp_boundary_cluster.boundary_demo.cluster_url
}

output "boundary_admin_username" {
  description = "The admin username for the Boundary cluster"
  value       = hcp_boundary_cluster.boundary_demo.username
}

output "boundary_admin_password" {
  description = "The admin password for the Boundary cluster"
  value       = random_string.admin_password.result
  sensitive   = true
}

output "boundary_cluster_tier" {
  description = "The tier of the HCP Boundary cluster"
  value       = hcp_boundary_cluster.boundary_demo.tier
}

output "boundary_cluster_state" {
  description = "The state of the HCP Boundary cluster"
  value       = hcp_boundary_cluster.boundary_demo.state
}

output "boundary_admin_auth_method" {
  description = "The Auth Method ID of the default UserPass auth method in the Global scope"
  value       = jsondecode(data.http.boundary_cluster_auth_methods.response_body).items[0].id
}
# output "boundary_workers" {
#   description = "The workers registered with the Boundary cluster"
#   value       = jsondecode(data.http.boundary_workers.response_body)
# }

output "boundary_worker_0_address" {
  description = "The address of the first worker registered with the Boundary cluster"
  value       = try(jsondecode(data.http.boundary_workers.response_body).items[0].address, "No worker available")
}

output "boundary_worker_1_address" {
  description = "The address of the second worker registered with the Boundary cluster"
  value       = try(jsondecode(data.http.boundary_workers.response_body).items[1].address, "No second worker available")
}

output "boundary_worker_0_resolved_ips" {
  description = "The resolved IP addresses of the first worker proxy address"
  value = try(
    split(",", 
      trimspace(
        data.external.worker_0_dns_lookup.result.ips
      )
    ),
    ["No worker available or DNS resolution failed"]
  )
}

output "boundary_worker_1_resolved_ips" {
  description = "The resolved IP addresses of the second worker proxy address"
  value = try(
    split(",", 
      trimspace(
        data.external.worker_1_dns_lookup.result.ips
      )
    ),
    ["No second worker available or DNS resolution failed"]
  )
}