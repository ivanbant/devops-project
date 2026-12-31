
variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"

  validation {
    condition     = can(regex("^[a-z]{2}(-gov)?-[a-z]+-[0-9]+$", var.aws_region))
    error_message = "AWS region must be a valid region format, for example us-east-1 ."
  }
}

variable "project_name" {
  description = "Project name used for AWS resource names"
  type        = string
  default     = "project-test"

  validation {
    condition = (
      length(var.project_name) >= 1 &&
      length(var.project_name) <= 80 &&
      can(regex("^[A-Za-z0-9][A-Za-z0-9_-]*$", var.project_name))
    )
    error_message = "Project name must be 1-80 characters, start with a letter or number, and contain only letters, numbers, hyphens and underscores."
  }
}


variable "node_instance_type" {
  description = "EC2 instance type for worker nodes"
  type        = string
  default     = "t3.medium"

  validation {
    condition     = can(regex("^[a-z][a-z0-9]*\\.[a-z0-9]+$", var.node_instance_type))
    error_message = "Instance type must use a valid-looking EC2 format, for example t3.medium."
  }
}

variable "node_capacity_type" {
  description = "EC2 capacity type for worker nodes"
  type        = string
  default     = "SPOT"

  validation {
    condition     = contains(["ON_DEMAND", "SPOT", "CAPACITY_BLOCK"], var.node_capacity_type)
    error_message = "Capacity type must be ON_DEMAND, SPOT or CAPACITY_BLOCK."
  }
}

variable "node_count" {
  description = "Number of worker nodes"
  type        = number
  default     = 2

  validation {
    condition     = var.node_count >= 1 && var.node_count <= 100
    error_message = "Node count must be between 1 and 100."
  }
}

variable "node_disk_size" {
  description = "Worker node disk size in GB"
  type        = number
  default     = 20

  validation {
    condition     = var.node_disk_size >= 20 && var.node_disk_size <= 16384
    error_message = "Node disk size must be between 20 and 16384 GB."
  }
}


variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "VPC CIDR must be a valid IPv4 CIDR block."
  }
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]

  validation {
    condition = (
      length(var.public_subnet_cidrs) >= 2 &&
      alltrue([for cidr in var.public_subnet_cidrs : can(cidrnetmask(cidr))])
    )
    error_message = "Provide at least two valid IPv4 public subnet CIDRs."
  }
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]

  validation {
    condition = (
      length(var.private_subnet_cidrs) >= 2 &&
      alltrue([for cidr in var.private_subnet_cidrs : can(cidrnetmask(cidr))])
    )
    error_message = "Provide at least two valid IPv4 private subnet CIDRs."
  }
}

