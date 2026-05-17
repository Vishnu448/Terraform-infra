// ============================================================
// AWS configuration
// ============================================================
aws_region  = "ap-south-1"

// ============================================================
// VPC configuration
// ============================================================
vpc_name = "skillorea-main-vpc"
vpc_cidr = "172.16.0.0/16"

availability_zones = ["ap-south-1a", "ap-south-1b", "ap-south-1c"]


// Public subnets (used for ALB, NAT Gateway, Bastion, etc.)
public_subnet_cidrs = [
  "172.16.0.0/20",   // ap-south-1a
  "172.16.16.0/20",  // ap-south-1b
  "172.16.32.0/20"   // ap-south-1c
]

// Private subnets (used for EKS worker nodes, app pods, DBs, etc.)
private_subnet_cidrs = [
  "172.16.48.0/20",  // ap-south-1a
  "172.16.64.0/20",  // ap-south-1b
  "172.16.80.0/20"   // ap-south-1c
]

// ============================================================
// NAT Gateway toggle
// ============================================================
create_nat_gateway = true

// ============================================================
// Common tags
// ============================================================
tags = {
  Environment = "stage"
  Project     = "skillorea"
  Owner       = "devops"
}


vpc_id             = "vpc-0bed8bc3bf4e56a34"
ami_id             = "ami-02d26659fd82cf299"   
instance_type      = "t3a.large"
subnet_id          = "subnet-0b56e267e1077a246" 
key_name           = "skillorea-keypair"
associate_public_ip = true
security_group_id  = "sg-0221c4a6f0a9ac321"     
volume_size        = 30
volume_type        = "gp3"
instance_name      = "skillorea-Jenkins-instance"
user_data_file     = "./modules/ec2/install_jenkins.sh"
cluster_name       = "skillorea-stage-eks"




