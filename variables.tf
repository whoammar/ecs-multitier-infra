variable "aws_region" {
  type = string
}
variable "vpc_name" {
  type = string
}
variable "vpc_cidr" {
  type = string
}
variable "assign_public_ip" {
  type = bool
}
variable "public_subnets" {
  type = list(string)
}
variable "private_subnets" {
  type = list(string)
}
variable "azs" {
  type = list(string)
}
variable "enable_nat_gateway" {
  type = bool
}
variable "create_eip" {
  type = bool
}
variable "create_ec2_sg" {
  type = bool
}
variable "ec2_ingress_rules" {
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}
variable "db_port" {
  type = number
}
variable "services" {
  type = map(object({
    image             = string
    port              = number
    cpu               = number
    memory            = number
    desired_count     = number
    environment       = map(string)
    path              = list(string)
    priority          = number
    health_check_path = string
  }))
}
variable "enable_autoscaling" {
  type    = bool
  default = false
}

variable "autoscaling" {
  type = object({
    min = number
    max = number
    cpu = number
  })
  default = {
    min = 1
    max = 4
    cpu = 70
  }
}