module "iam-role" {
  source = "../../modules/iam-role"
  env ="dev"
  service = "ec2.amazonaws.com"
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
  
}

module "vpc" { 
    source = "../../modules/vpc"
    vpc_cidr = "10.0.0.0/16"
    subnet_cidr = "10.0.1.0/24"
    az = "us-east-1a"
    env ="dev"
}


module "sg" {
  source = "../../modules/security-group"
  vpc_id = module.vpc.vpc_id
  env    = "dev"
}


module "ec2" {
  source = "../../modules/ec2"
  ami           = "ami-0360c520857e3138f"
  instance_type = "t3.micro"
  subnet_id     = module.vpc.subnet_id
  sg_id         = module.sg.sg_id
  env           = "dev"
  
}

module "s3" {
  source = "../../modules/s3"
  bucket_name = "testing-bucket-image-storage"
  env = "dev"
}