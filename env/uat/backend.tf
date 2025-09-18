terraform {
  
  backend "s3" {
    bucket         = "cmacaw-uat-terraform-state"  
    key            = "terraform.tfstate"  
    region         = "us-east-1"
    dynamodb_table = "terraform-locks-uat"
  }
}