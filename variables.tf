variable "region" {
  description = "AWS Region where the EC2 instance, RDS database, and networking resources are created."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Short name used as a prefix for resource names and tags."
  type        = string
  default     = "ec2-rds-lab"

  validation {
    condition     = can(regex("^[a-z0-9-]{3,40}$", var.project_name))
    error_message = "project_name must be 3-40 characters of lowercase letters, numbers, and hyphens."
  }
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "IPv4 CIDR block for the public subnet that hosts the EC2 instance."
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidrs" {
  description = "IPv4 CIDR blocks for the private subnets. RDS requires a DB subnet group spanning at least two Availability Zones."
  type        = list(string)
  default     = ["10.0.10.0/24", "10.0.11.0/24"]

  validation {
    condition     = length(var.private_subnet_cidrs) >= 2
    error_message = "At least two private subnet CIDRs are required for the RDS DB subnet group."
  }
}

variable "instance_type" {
  description = "EC2 instance type for the application instance."
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Optional EC2 key pair name for SSH access. Leave null to create the instance without an SSH key."
  type        = string
  default     = null
}

variable "ssh_cidr" {
  description = "CIDR allowed to SSH to the EC2 instance. Restrict this to your own IP in real environments."
  type        = string
  default     = "0.0.0.0/0"
}

variable "http_cidr" {
  description = "CIDR allowed to reach the EC2 instance over HTTP/HTTPS."
  type        = string
  default     = "0.0.0.0/0"
}

variable "db_engine" {
  description = "RDS database engine."
  type        = string
  default     = "mysql"
}

variable "db_engine_version" {
  description = "RDS database engine version prefix. RDS resolves this to the latest matching minor version."
  type        = string
  default     = "8.0"
}

variable "db_instance_class" {
  description = "RDS DB instance class."
  type        = string
  default     = "db.t3.micro"
}

variable "db_name" {
  description = "Name of the initial database created inside the RDS instance."
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Master username for the RDS instance. The password is managed by RDS in Secrets Manager."
  type        = string
  default     = "appadmin"
}

variable "db_port" {
  description = "Database port. Must match the port used by the referenced security group rules."
  type        = number
  default     = 3306
}

variable "db_allocated_storage" {
  description = "RDS allocated storage in GiB."
  type        = number
  default     = 20
}
