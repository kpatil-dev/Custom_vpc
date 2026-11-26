variable "vpc_cidr" {
    description = "cidr block"
    type = string
    default = "10.0.0.0/16"
}
variable "aws_region" {
 description = "region were infra will be created"
 type = string
 default = "ap-south-1"  
}
variable "public_subnet_cidr" {
  description = "public subnet cidr"
  type = string
  default = "10.0.1.0/24"

}
variable "private_subnet_cidr" {
  description = "private subnet cidr"
  type = string
  default = "10.0.2.0/24"
}

#you can provide in following way in terrform.tfvars file for better use
# aws_region         = "ap-south-1"
# vpc_cidr           = "10.0.0.0/16"
# public_subnet_cidr = "10.0.1.0/24"
# private_subnet_cidr = "10.0.2.0/24"

variable "ssh_allowed_cidr" {
  description = "allowed ssh through"
  type = string
  default = "116.74.156.11/32"  
}

variable "instance_type" {
  type = string
  default = "t3.micro"
}

variable "key_name" {
  type = string
  default = "project02-key"
}