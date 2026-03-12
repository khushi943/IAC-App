variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "volume_size" {
  description = "EBS volume size"
  type        = number
}

variable "ssh_allowed_ip" {
  description = "IP allowed to SSH to EC2"
  type        = string
}