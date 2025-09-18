variable "vpc_id" {
  description = "The ID of the VPC where the security group will be created"
  type        = string
}

variable "env" {
  description = "Environment name (dev/uat/prod)"
  type        = string
}
