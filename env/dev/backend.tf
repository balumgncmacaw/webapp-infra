terraform {
  
  backend "s3" {
    bucket         = "cmacaw-dev-terraform-state-1"  
    key            = "terraform.tfstate"  
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
  }
}