output "alb_dns_name" {
  value = aws_lb.this.dns_name
}

output "app_url" {
  value = "https://${var.domain_name}"
}

output "rds_endpoint" {
  value = aws_db_instance.this.address
}

output "uploads_bucket" {
  value = aws_s3_bucket.uploads.bucket
}

output "prometheus_workspace_id" {
  value = aws_prometheus_workspace.this.id
}

output "grafana_workspace_endpoint" {
  value = aws_grafana_workspace.this.endpoint
}
