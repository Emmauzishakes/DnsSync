variable "aws_region" {
  default = "us-east-1"
}

variable "domain_name" {
  description = "Domain name"
}

variable "web_server_ip" {
  description = "Public IP of EC2"
}

variable "my_ip" {
  description = "Your public IP in CIDR notation"
  type = string
}