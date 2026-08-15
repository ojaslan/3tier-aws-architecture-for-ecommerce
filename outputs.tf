output "vpc_id" {
  value = aws_vpc.main.id
}

output "availability_zones" {
  value = var.availability_zones
}

output "alb_dns_name" {
  value = aws_lb.app.dns_name
}

output "cloudfront_domain_name" {
  value = aws_cloudfront_distribution.app.domain_name
}

output "rds_endpoint" {
  value     = aws_db_instance.main.address
  sensitive = true
}

output "redis_primary_endpoint" {
  value     = aws_elasticache_replication_group.redis.primary_endpoint_address
  sensitive = true
}

output "s3_assets_bucket" {
  value = aws_s3_bucket.assets.bucket
}

output "sns_alert_topic" {
  value = aws_sns_topic.alerts.arn
}

output "ecr_repository" {
  value = var.enable_cicd ? aws_ecr_repository.app[0].repository_url : null
}
