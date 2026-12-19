terraform {
  backend "s3" {
    bucket = "eks-radar-tfstate-749771281095-ap-south-1"
    key    = "eks-radar/terraform.tfstate"
    region = "ap-south-1"
  }
}
