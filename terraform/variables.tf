variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance type"
}

variable "key_name" {
  type        = string
  description = "Existing EC2 key pair name"
}

variable "my_ip" {
  type        = string
  description = "Your public IP in CIDR format, e.g. 1.2.3.4/32"
}
