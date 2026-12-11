output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.networking.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block of the created VPC"
  value       = module.networking.vpc_cidr
}

output "public_subnet_ids" {
  description = "IDs of public subnets"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of private subnets"
  value       = module.networking.private_subnet_ids
}

output "alb_security_group_id" {
  description = "Security Group ID for Application Load Balancer"
  value       = module.security.alb_security_group_id
}

output "app_security_group_id" {
  description = "Security Group ID for application"
  value       = module.security.app_security_group_id
}

output "postgres_security_group_id" {
  description = "Security Group ID for PostgreSQL"
  value       = module.security.postgres_security_group_id
}

output "redis_security_group_id" {
  description = "Security Group ID for Redis"
  value       = module.security.redis_security_group_id
}