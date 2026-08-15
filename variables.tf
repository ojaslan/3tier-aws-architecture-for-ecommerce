variable "aws_region" {
  description = "AWS region. Use a region with at least 3 AZs."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name used in resource names and tags."
  type        = string
  default     = "ecommerce-3az"
}

variable "environment" {
  type    = string
  default = "prod"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Three AZs for high availability."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1c"]

  validation {
    condition     = length(var.availability_zones) == 3
    error_message = "Exactly three availability zones are required for this architecture."
  }
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "min_size" {
  type    = number
  default = 3
}

variable "desired_capacity" {
  type    = number
  default = 3
}

variable "max_size" {
  type    = number
  default = 6
}

variable "db_instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "db_name" {
  type    = string
  default = "ecommerce"
}

variable "db_username" {
  type      = string
  default   = "appadmin"
  sensitive = true
}

variable "redis_node_type" {
  type    = string
  default = "cache.t3.micro"
}

variable "redis_replicas" {
  type    = number
  default = 2
}

variable "domain_name" {
  description = "Optional DNS name. Leave empty to use the CloudFront generated domain."
  type        = string
  default     = ""
}

variable "enable_cicd" {
  description = "Enable the optional CodePipeline/CodeBuild/CodeDeploy skeleton."
  type        = bool
  default     = false
}

variable "github_connection_arn" {
  description = "Existing CodeConnections ARN for GitHub. Required only when enable_cicd=true."
  type        = string
  default     = ""
}

variable "github_owner" {
  type    = string
  default = ""
}

variable "github_repo" {
  type    = string
  default = ""
}

variable "github_branch" {
  type    = string
  default = "main"
}
