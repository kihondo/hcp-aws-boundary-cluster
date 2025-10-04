##############################################################
# Security Group for Boundary Worker
##############################################################

resource "aws_security_group" "boundary_worker_sg" {
  name        = "${var.boundary_prefix}-boundary-worker-sg"
  description = "Security group for Session Manager access"
  vpc_id      = aws_vpc.boundary_vpc.id

  tags = {
    Name        = "${var.boundary_prefix}-boundary-worker-sg"
    environment = var.boundary_environment
  }
}

##############################################################
# Security Group Ingress Rules for Boundary Worker
##############################################################
resource "aws_vpc_security_group_ingress_rule" "boundary_worker_ssh_access" {
  security_group_id = aws_security_group.boundary_worker_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
  description       = "SSH access for Boundary Worker management"

  tags = {
    Name        = "${var.boundary_prefix}-boundary-worker-ssh"
    environment = var.boundary_environment
  }
}

resource "aws_vpc_security_group_ingress_rule" "boundary_worker_ingress_traffic" {
  security_group_id = aws_security_group.boundary_worker_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 9202
  to_port           = 9202
  ip_protocol       = "tcp"
  description       = "Inbound traffic for Boundary Worker proxy connections"

  tags = {
    Name        = "${var.boundary_prefix}-boundary-worker-ingress"
    environment = var.boundary_environment
  }
}

##############################################################
# Security Group Egress Rules for Boundary Worker
##############################################################

resource "aws_vpc_security_group_egress_rule" "boundary_worker_egress_traffic" {
  security_group_id = aws_security_group.boundary_worker_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
  description       = "All outbound traffic for Boundary Worker to HCP Boundary via NAT Gateway"

  tags = {
    Name        = "${var.boundary_prefix}-boundary-worker-all-egress"
    environment = var.boundary_environment
  }
}

##############################################################
# Security Group for Bastion Host
##############################################################

resource "aws_security_group" "bastion_host_sg" {
  name        = "bastion-host-sg"
  description = "Security group for Bastion Host"
  vpc_id      = aws_vpc.boundary_vpc.id

  tags = {
    Name        = "bastion-host-sg"
    environment = var.boundary_environment
  }
}

##############################################################
# Security Group Ingress Rules for Bastion Host
##############################################################
resource "aws_vpc_security_group_ingress_rule" "bastion_host_ssh_access" {
  security_group_id = aws_security_group.bastion_host_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
  description       = "SSH access for Bastion Host management"

  tags = {
    Name        = "bastion-host-ssh"
    environment = var.boundary_environment
  }
}

##############################################################
# Security Group Egress Rules for Bastion Host
##############################################################

resource "aws_vpc_security_group_egress_rule" "bastion_host_egress_traffic" {
  security_group_id = aws_security_group.bastion_host_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
  description       = "All outbound traffic for Bastion Host to HCP Boundary via NAT Gateway"

  tags = {
    Name        = "bastion-host-all-egress"
    environment = var.boundary_environment
  }
}