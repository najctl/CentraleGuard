variable "aws_region" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "public_subnet_cidr" {
  type = string
}

variable "private_subnet_cidr" {
  type = string
}

variable "ami_id" {
  type = string
}

variable "admin_cidr" {
  type = string
}

locals {
  endpoint = "http://127.0.0.1:4566"
  prefix   = "centraleguard-${var.environment}"
  hosts = {
    gateway     = "t3.small"
    application = "t3.medium"
    data        = "t3.medium"
    monitoring  = "t3.medium"
  }
}
