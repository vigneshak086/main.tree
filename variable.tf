variable "aws_region" {
  description = "The AWS region to deploy resources"
  default     = "ap-south-1"
}

variable "aws_vpc_cidr" {
  description = "The CIDR block for the VPC"
  default     = "10.0.0.0/16"
}

variable "aws_subnet_public" {
  description = "The CIDR block for the public subnet"
  default     = "10.0.1.0/24"
}

variable "aws_key_name" {
  description = "The name of the key pair to use for the instance"
  default     = "keymumbai"
}

variable "my_ip" {
  description = "your ip address with cidr"
 
}
