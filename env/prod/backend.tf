terraform {
  
  backend "s3" {
    bucket         = "cmacaw-prod-terraform-state"  
    key            = "terraform.tfstate"  
    region         = "us-east-1"
    dynamodb_table = "terraform-locks-prod"
  }
}