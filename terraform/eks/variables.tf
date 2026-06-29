variable "aws_region" {
  type        = string
  description = "AWS region for the EKS cluster"
  default     = "us-east-1"
}

variable "aws_profile" {
  type        = string
  description = "AWS CLI profile to use for authentication"
  default     = "default"
}

variable "aws_shared_credentials_file" {
  type        = string
  description = "Path to AWS shared credentials file"
  default     = "~/.aws/credentials"
}

variable "cluster_name" {
  type        = string
  description = "Name of the EKS cluster"
  default     = "microservices-demo-eks"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  type        = list(string)
  description = "List of public subnet CIDRs"
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "private_subnets" {
  type        = list(string)
  description = "List of private subnet CIDRs"
  default     = ["10.0.11.0/24", "10.0.12.0/24", "10.0.13.0/24"]
}

variable "node_group_instance_type" {
  type        = string
  description = "EC2 instance type for worker nodes"
  default     = "t3.medium"
}

variable "node_group_desired_capacity" {
  type        = number
  description = "Desired number of worker nodes"
  default     = 2
}

variable "node_group_min_size" {
  type        = number
  description = "Minimum number of worker nodes"
  default     = 1
}

variable "node_group_max_size" {
  type        = number
  description = "Maximum number of worker nodes"
  default     = 3
}

variable "cluster_version" {
  type        = string
  description = "Kubernetes version for EKS"
  default     = "1.28"
}

variable "environment" {
  type        = string
  description = "Deployment environment label"
  default     = "dev"
}
