variable "aws_region" {
  default = "us-east-1"
}

variable "project_name" {
  default = "bincom-drupal"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "instance_type" {
  default = "t3.small"
}

variable "db_instance_class" {
  default = "db.t3.micro"
}

variable "db_username" {
  default = "drupaladmin"
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "ssh_public_key" {
  description = "SSH public key content for the EC2 key pair"
  type        = string
}

variable "admin_ip" {
  description = "Your public IPv4 address in CIDR notation"
  type        = string
}

variable "db_multi_az" {
  description = "Enable Multi-AZ RDS for higher availability"
  type        = bool
  default     = false
}

variable "desired_capacity" {
  default = 2
}

variable "min_size" {
  default = 2
}

variable "max_size" {
  default = 4
}
