
output "vpc_id" {
  description = "Production VPC ID"
  value       = module.networking.vpc_id
}

output "vpc_cidr" {
  description = "Production VPC CIDR"
  value       = module.networking.vpc_cidr
}

output "public_subnet_ids" {
  description = "Production public subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Production private subnet IDs"
  value       = module.networking.private_subnet_ids
}

output "alb_security_group_id" {
  value = module.security.alb_security_group_id
}

output "app_security_group_id" {
  value = module.security.app_security_group_id
}

output "postgres_security_group_id" {
  value = module.security.postgres_security_group_id
}

output "redis_security_group_id" {
  value = module.security.redis_security_group_id
}
