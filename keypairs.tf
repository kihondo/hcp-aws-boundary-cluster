locals {
  boundary_worker_private_key_filename = "${var.boundary_prefix}-ssh-key.pem"
}

resource "tls_private_key" "boundary_worker_key" {
  algorithm = "ED25519"
}

resource "aws_key_pair" "boundary_worker_keypair" {
  key_name   = local.boundary_worker_private_key_filename
  public_key = tls_private_key.boundary_worker_key.public_key_openssh
}

