variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "cinepal"
}

variable "vpc_cidr" {
  type    = string
  default = "10.20.0.0/16"
}

variable "domain_name" {
  type = string
}

variable "zone_id" {
  type = string
}

variable "app_port" {
  type    = number
  default = 8080
}

variable "instance_type" {
  type    = string
  default = "t3.small"
}

variable "key_name" {
  type    = string
  default = null
}

variable "ssh_allowed_cidr" {
  type    = string
  default = null
}

variable "uploads_bucket_name" {
  type = string
}

variable "app_artifact_bucket" {
  type    = string
  default = ""
}

variable "app_artifact_key" {
  type = string
}

variable "db_name" {
  type    = string
  default = "cinepal"
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "db_instance_class" {
  type    = string
  default = "db.t4g.micro"
}

variable "db_allocated_storage" {
  type    = number
  default = 20
}

variable "db_engine_version" {
  type    = string
  default = "16.2"
}

variable "prometheus_workspace_alias" {
  type    = string
  default = "cinepal-amp"
}

variable "grafana_workspace_name" {
  type    = string
  default = "cinepal-grafana"
}

variable "app_env" {
  type    = map(string)
  default = {}
}

variable "tags" {
  type    = map(string)
  default = {}
}
