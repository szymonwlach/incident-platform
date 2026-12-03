variable "instance_type" {
  description = "EC2 instance type for the k3s node"
  type        = string
  default     = "t3.small"
}
variable "region" {
  description = "AWS region for all resources"
  type        = string
  default     = "eu-central-1"
}

variable "project" {
  description = "Project name used in tags and resource names"
  type        = string
  default     = "incident-platform"
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "db_engine_version" {
  description = "PostgreSQL major version"
  type        = string
  default     = "18"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key for EC2 access"
  type        = string
  default     = "~/.ssh/incident-platform.pub"
}