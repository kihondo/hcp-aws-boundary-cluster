######################################################
# HCP Provider Variables
######################################################

variable "hcp_project_id" {
  description = "hcp project id"
  type        = string
  default     = ""
}

variable "hcp_client_id" {
  description = "hcp client id"
  type        = string
  default     = ""
}

variable "hcp_client_secret" {
  description = "hcp client secret"
  type        = string
  default     = ""
}

######################################################
# HCP Boundary Variables
######################################################

variable "boundary_user" {
  type    = string
  default = "admin"
}

variable "boundary_cluster_id" {
  description = "The ID of the HCP Boundary cluster"
  type        = string
  default     = "aws-hcp-boundary-cluster"
}

variable "tier" {
  description = "The tier of the HCP Boundary cluster"
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Standard", "Plus"], var.tier)
    error_message = "The tier must be either 'Standard' or 'Plus'."
  }
}