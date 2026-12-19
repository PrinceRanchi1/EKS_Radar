
variable "aws_region" {
  description = "AWS region for EKS Radar"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 Spot administration server instance type"
  type        = string
  default     = "c7i-flex.large"
}

variable "key_name" {
  description = "Existing AWS EC2 key pair name"
  type        = string
}

variable "my_ip" {
  description = "Administrator public IP address with /32"
  type        = string
}

variable "volume_size" {
  description = "EC2 root EBS volume size in GB"
  type        = number
  default     = 30
}
