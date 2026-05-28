# Terraform AWS Stack

Creates a full AWS stack for the Rust API on EC2 behind an ALB, with RDS Postgres, S3 uploads, ACM + Route53, and AWS Managed Prometheus + Grafana.

## Prereqs

- Terraform 1.5+
- AWS credentials with permissions for VPC, EC2, ALB, RDS, S3, ACM, Route53, AMP, and Grafana
- A Route53 hosted zone for your domain

## Usage

1. Edit variables in a terraform.tfvars file.
2. Run terraform init, plan, and apply.

## Required variables

- domain_name
- zone_id
- uploads_bucket_name
- app_artifact_key
- db_username
- db_password

## App artifact

Upload the compiled Rust binary to S3 and set app_artifact_bucket and app_artifact_key. The instance downloads the binary and runs it via systemd.

## Outputs

- ALB DNS
- App URL
- RDS endpoint
- AMP/Grafana workspace identifiers
