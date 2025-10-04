output "boundary_worker_private_key" {
  description = "Private key for SSH access"
  value       = tls_private_key.boundary_worker_key.private_key_openssh
  sensitive   = true
}
# terraform output -raw boundary_worker_private_key > boundary-worker-sshkey.pem
# chmod 400 boundary-worker-sshkey.pem

output "bastion_host_public_ip" {
  description = "Public IP address of the bastion host"
  value       = aws_instance.bastion_host.public_ip
}

output "boundary_worker1_private_ip" {
  description = "Private IP address of the boundary worker instance"
  value       = aws_instance.boundary_worker_instance01.private_ip
}

output "boundary_worker2_private_ip" {
  description = "Private IP address of the boundary worker instance"
  value       = aws_instance.boundary_worker_instance02.private_ip
}

output "boundary_worker3_private_ip" {
  description = "Private IP address of the boundary worker instance"
  value       = aws_instance.boundary_worker_instance03.private_ip
}