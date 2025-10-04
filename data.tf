# Get the default userpass auth method ID from the HCP cluster
/**
This approach is used because HCP Boundary doesn't expose auth method details through Terraform data sources directly,
so you use the HTTP data source to call the Boundary API directly.
**/
data "http" "boundary_cluster_auth_methods" {
  url = "${hcp_boundary_cluster.boundary_demo.cluster_url}/v1/auth-methods?filter=%22password%22+in+%22%2Fitem%2Ftype%22&scope_id=global"
}

# Authenticate to get token for protected endpoints
data "http" "boundary_auth_token" {
  url    = "${hcp_boundary_cluster.boundary_demo.cluster_url}/v1/auth-methods/${jsondecode(data.http.boundary_cluster_auth_methods.response_body).items[0].id}:authenticate"
  method = "POST"
  
  request_headers = {
    "Content-Type" = "application/json"
  }
  
  request_body = jsonencode({
    command = "login"
    attributes = {
      login_name = hcp_boundary_cluster.boundary_demo.username
      password   = random_string.admin_password.result
    }
  })
}

# Query workers with authentication
data "http" "boundary_workers" {
  url = "${hcp_boundary_cluster.boundary_demo.cluster_url}/v1/workers?scope_id=global"
  
  request_headers = {
    "Authorization" = "Bearer ${jsondecode(data.http.boundary_auth_token.response_body).attributes.token}"
  }
  
  depends_on = [data.http.boundary_auth_token]
}

# DNS lookup for first worker
data "external" "worker_0_dns_lookup" {
  program = ["bash", "-c", <<-EOF
    set -e
    WORKER_DATA='${data.http.boundary_workers.response_body}'
    WORKER_ADDRESS=$(echo "$WORKER_DATA" | jq -r '.items[0].address // empty')
    
    if [ -n "$WORKER_ADDRESS" ] && [ "$WORKER_ADDRESS" != "empty" ]; then
      # Strip port number from address
      HOSTNAME=$${WORKER_ADDRESS%:*}
      # Get IP addresses and format as comma-separated
      IPS=$(nslookup "$HOSTNAME" 2>/dev/null | grep -A 20 "Non-authoritative answer:" | grep "Address:" | awk '{print $2}' | paste -sd "," -)
      if [ -n "$IPS" ]; then
        echo "{\"ips\": \"$IPS\"}"
      else
        echo "{\"ips\": \"DNS lookup failed\"}"
      fi
    else
      echo "{\"ips\": \"No worker available\"}"
    fi
  EOF
  ]
  
  depends_on = [data.http.boundary_workers]
}

# DNS lookup for second worker
data "external" "worker_1_dns_lookup" {
  program = ["bash", "-c", <<-EOF
    set -e
    WORKER_DATA='${data.http.boundary_workers.response_body}'
    WORKER_ADDRESS=$(echo "$WORKER_DATA" | jq -r '.items[1].address // empty')
    
    if [ -n "$WORKER_ADDRESS" ] && [ "$WORKER_ADDRESS" != "empty" ]; then
      # Strip port number from address
      HOSTNAME=$${WORKER_ADDRESS%:*}
      # Get IP addresses and format as comma-separated
      IPS=$(nslookup "$HOSTNAME" 2>/dev/null | grep -A 20 "Non-authoritative answer:" | grep "Address:" | awk '{print $2}' | paste -sd "," -)
      if [ -n "$IPS" ]; then
        echo "{\"ips\": \"$IPS\"}"
      else
        echo "{\"ips\": \"DNS lookup failed\"}"
      fi
    else
      echo "{\"ips\": \"No second worker available\"}"
    fi
  EOF
  ]
  
  depends_on = [data.http.boundary_workers]
}