# HCP Boundary Cluster

This Terraform configuration creates and manages an HCP Boundary cluster on HashiCorp Cloud Platform (HCP).

## Architecture

* [High Level Architecture](https://developer.hashicorp.com/hcp/docs/boundary/security-model#high-level-architecture)

## Accessing the Boundary Cluster

After running `terraform apply`, you can access your HCP Boundary cluster using the output values.

### 1. Get Terraform Outputs

```bash
# View all outputs
terraform output

# Get specific outputs (raw format)
terraform output -raw boundary_cluster_url
terraform output -raw boundary_admin_username  
terraform output boundary_admin_password
```

### 2. Access via Web UI

1. **Get the cluster URL:**
   ```bash
   terraform output -raw boundary_cluster_url
   # Example: https://7f29eafd-0399-4036-a41a-662a97926fcb.boundary.hashicorp.cloud
   ```

2. **Get admin credentials:**
   ```bash
   USERNAME=$(terraform output -raw boundary_admin_username)
   PASSWORD=$(terraform output -raw boundary_admin_password)
   
   echo "Username: $USERNAME"
   echo "Password: $PASSWORD"
   ```

3. **Open the Boundary UI:**
   - Navigate to the cluster URL in your browser
   - Login with the admin credentials

## Security Notes

- The admin password is generated randomly and marked as sensitive
- Store credentials securely (e.g., in a password manager)
- Consider rotating the admin password after initial setup

## Additional Resources

- [HCP Boundary Documentation](https://developer.hashicorp.com/hcp/docs/boundary)
- [Boundary CLI Documentation](https://developer.hashicorp.com/boundary/docs/commands)
- [Boundary API Documentation](https://developer.hashicorp.com/boundary/api-docs)