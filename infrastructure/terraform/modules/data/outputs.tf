output "db_endpoint" {
  value = aws_db_instance.this.address
}

output "memcached_endpoint" {
  value = aws_elasticache_cluster.this.configuration_endpoint
}

output "rabbitmq_endpoint" {
  value = aws_mq_broker.this.instances[0].endpoints[0]
}
