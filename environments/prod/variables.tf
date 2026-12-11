
variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "prod"
}

variable "vpc_cidr" {
  description = "Production VPC CIDR"
  type        = string
}

variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "Production public subnet CIDRs"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "Production private subnet CIDRs"
  type        = list(string)
}
