output "vpc_id" {
  value = module.network.vpc_id
}

output "private_subnet_ids" {
  value = module.network.private_subnet_ids
}

output "app_security_group_id" {
  value = module.security.app_sg_id
}

output "backend_security_group_id" {
  value = module.security.backend_sg_id
}

output "db_endpoint" {
  value = module.data.db_endpoint
}

output "memcached_endpoint" {
  value = module.data.memcached_endpoint
}

output "rabbitmq_endpoint" {
  value = module.data.rabbitmq_endpoint
}

output "ecr_repository_url" {
  value = module.compute.ecr_repository_url
}
