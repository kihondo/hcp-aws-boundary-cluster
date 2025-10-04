data "aws_ami" "boundary_worker_ami" {

  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-2.0*-x86_64-gp2"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }

}

#############################################################
# boundary Private Instance 01
#############################################################

resource "aws_instance" "boundary_worker_instance01" {
  ami                         = data.aws_ami.boundary_worker_ami.id
  instance_type               = var.boundary_worker_type
  key_name                    = aws_key_pair.boundary_worker_keypair.key_name
  subnet_id                   = aws_subnet.boundary_private_subnet01.id
  associate_public_ip_address = false
  vpc_security_group_ids      = [aws_security_group.boundary_worker_sg.id]
  user_data                   = templatefile("${path.module}/templates/vm_user_data.sh.tpl", {})

  tags = {
    Name        = "${var.boundary_prefix}-worker-instance01"
    environment = "${var.boundary_environment}"
  }
}

#############################################################
# boundary Private Instance 02
#############################################################

resource "aws_instance" "boundary_worker_instance02" {
  ami                         = data.aws_ami.boundary_worker_ami.id
  instance_type               = var.boundary_worker_type
  key_name                    = aws_key_pair.boundary_worker_keypair.key_name
  subnet_id                   = aws_subnet.boundary_private_subnet02.id
  associate_public_ip_address = false
  vpc_security_group_ids      = [aws_security_group.boundary_worker_sg.id]
  user_data                   = templatefile("${path.module}/templates/vm_user_data.sh.tpl", {})

  tags = {
    Name        = "${var.boundary_prefix}-worker-instance02"
    environment = "${var.boundary_environment}"
  }
}

#############################################################
# boundary Private Instance 03
#############################################################

resource "aws_instance" "boundary_worker_instance03" {
  ami                         = data.aws_ami.boundary_worker_ami.id
  instance_type               = var.boundary_worker_type
  key_name                    = aws_key_pair.boundary_worker_keypair.key_name
  subnet_id                   = aws_subnet.boundary_private_subnet03.id
  associate_public_ip_address = false
  vpc_security_group_ids      = [aws_security_group.boundary_worker_sg.id]
  user_data                   = templatefile("${path.module}/templates/vm_user_data.sh.tpl", {})

  tags = {
    Name        = "${var.boundary_prefix}-worker-instance03"
    environment = "${var.boundary_environment}"
  }
}
