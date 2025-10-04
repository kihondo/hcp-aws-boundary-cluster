data "aws_ami" "bastion_host_ami" {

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

resource "aws_eip" "bastion_host_eip" {

  tags = {
    Name        = "bastion-host-eip"
    environment = "${var.boundary_environment}"
  }
}

resource "aws_eip_association" "bastion_host_eip_assoc" {
  instance_id   = aws_instance.bastion_host.id
  allocation_id = aws_eip.bastion_host_eip.id
}

resource "aws_instance" "bastion_host" {
  ami                    = data.aws_ami.bastion_host_ami.id
  instance_type          = var.bastion_instance_type
  key_name               = aws_key_pair.boundary_worker_keypair.key_name
  subnet_id              = aws_subnet.boundary_public_subnet01.id
  vpc_security_group_ids = [aws_security_group.bastion_host_sg.id]

  tags = {
    Name        = "bastion-host"
    environment = "${var.boundary_environment}"
  }
}
