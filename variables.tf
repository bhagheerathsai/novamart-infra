variable "vpc_cidr" {
  type        = string
  description = "This is the CIDR range of the VPC"
  default     = "10.0.0.0/16"
}

variable "aws_region" {
  type        = string
  description = "this is the azure region"
  default     = "us-east-1"
}


variable "enable_dns_hostnames" {
  type        = bool
  description = "This is the value of dns hostnames"
  default     = true
}

variable "subnet_cidr" {
  type        = string
  description = "This is the CIDR range of the subnet"
  default     = "10.0.0.0/24"
}

variable "map_public_ip_on_launch" {
  type        = bool
  description = "This is the value of public ip on launch"
  default     = true
}

variable "http_port" {
  type        = number
  description = "This is the port number for ingress"
}

variable "aws_instance_type" {
  type        = string
  description = "this is the instance type"
}

variable "company" {
  type        = string
  default     = "Novamart LLC"
  description = "This is the stakeholder name"

}

variable "project" {
  type        = string
  default     = "novamartsales"
  description = "this is projectname in company"
}

variable "environment" {
  type        = string
  default     = "Development"
  description = "Environment of the project"
}

variable "billing-code" {
  type = number
  #default = 10053
  description = "Billing code of the project"
}

/*
variable "prefix" {
  type = string
  default = "novamart"
  description = "every resource should have this prefix tagged in the resource name"
}
*/