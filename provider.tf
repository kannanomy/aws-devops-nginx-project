provider "aws" {
  region = "ap-south-1"
}

terraform {
  backend "s3" {
    bucket = "kannan-tf-state-unique-98765"
    key    = "nginx-project/terraform.tfstate"
    region = "ap-south-1"
  }
}
  