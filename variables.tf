variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "List of public subnet CIDR blocks"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of private subnet CIDR blocks"
  type        = list(string)
}

variable "availability_zones" {
  description = "List of AWS availability zones"
  type        = list(string)
}

variable "create_nat_gateway" {
  description = "Whether to create a NAT Gateway for private subnets"
  type        = bool
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
}


variable "ami_id" {
  type        = string
  description = "Ubuntu AMI ID"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  type        = string
  description = "Target subnet ID for EC2"
}

variable "key_name" {
  type        = string
  description = "Existing EC2 key pair name"
}

variable "associate_public_ip" {
  type        = bool
  default     = true
}

variable "security_group_id" {
  type        = string
  description = "Security group to attach to instance"
}

variable "volume_size" {
  type        = number
  default     = 20
}

variable "volume_type" {
  type        = string
  default     = "gp3"
}

variable "instance_name" {
  type        = string
  description = "Instance name tag"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where instance will be launched"
}

variable "user_data_file" {
  description = "Path to EC2 user data script for bootstrapping (optional)"
  type        = string
  default     = ""
}


variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}
