variable "ami_id" {
  description = "AMI ID for Ubuntu instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "Subnet ID where instance will be launched"
  type        = string
}

variable "key_name" {
  description = "Name of the existing EC2 key pair (.pem file)"
  type        = string
}

variable "associate_public_ip" {
  description = "Assign a public IP to the instance"
  type        = bool
  default     = true
}

variable "security_group_id" {
  description = "Security group ID for the instance"
  type        = string
}

variable "volume_size" {
  description = "Root volume size (GB)"
  type        = number
  default     = 20
}

variable "volume_type" {
  description = "EBS volume type"
  type        = string
  default     = "gp3"
}

variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}

variable "vpc_id" {
  description = "VPC ID where the EC2 instance is created"
  type        = string
}

variable "user_data_file" {
  description = "Optional startup script for EC2 instance"
  type        = string
  default     = ""
}

