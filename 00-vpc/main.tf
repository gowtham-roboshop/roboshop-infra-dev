module "vpc" {
    # source = "../terraform-aws-vpc"
    source = "git::https://github.com/gowtham-roboshop/terraform-aws-vpc.git?ref=main"
    project = var.project
    environment = var.environment
    
}