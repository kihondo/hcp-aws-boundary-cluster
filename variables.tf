variable "region" {
  description = "The region where the resources are created."
  default     = "ap-southeast-1"
}

#############################################################
# boundary VPC Variables
#############################################################

variable "boundary_vpc_address_space" {
  description = "The CIDR block for the boundary VPC."
  default     = "10.0.0.0/16"
}

variable "boundary_prefix" {
  description = "The prefix for the boundary resources."
  default     = "boundary"
}

variable "boundary_environment" {
  description = "The environment for the boundary resources."
  default     = "dev"
}

variable "boundary_public_subnet_cidr" {
  description = "The CIDR block for the boundary public subnets."
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "boundary_private_subnet_cidr" {
  description = "The CIDR block for the boundary private subnets."
  default     = ["10.0.253.0/24", "10.0.254.0/24", "10.0.255.0/24"]
}

variable "boundary_worker_type" {
  description = "Specifies the Boundary Worker instance type."
  default     = "t2.micro"
}


variable "bastion_instance_type" {
  description = "Specifies the Bastion instance type."
  default     = "t2.micro"
}
