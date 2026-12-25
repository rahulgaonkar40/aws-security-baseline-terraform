variable "aws_region" {
  description = "AWS region for the security baseline"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project prefix for resource naming and tagging"
  type        = string
  default     = "aws-security-baseline"
}

variable "vpc_cidr" {
  description = "CIDR block for the baseline VPC"
  type        = string
  default     = "10.0.0.0/16"
}
