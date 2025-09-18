variable "env" {}
variable "service" { 
    description = "Service that assumes this role (e.g. ec2.amazonaws.com)"
     }
variable "policy_arn" { 
    description = "ARN of IAM policy to attach" 
    }
