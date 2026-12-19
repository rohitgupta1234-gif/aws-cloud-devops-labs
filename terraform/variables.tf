variable "aws_region" {
  description = "AWS region for the learning lab"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Prefix for lab resource names"
  type        = string
  default     = "aws-devops-lab"
}

variable "vpc_cidr" {
  description = "CIDR block for the lab VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the lab subnet"
  type        = string
  default     = "10.0.1.0/24"
}
