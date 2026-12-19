terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }




    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.0"
    }
  }
}


provider "aws" {
  region = "ap-south-1"
}




provider "helm" {
  kubernetes = {
    host = aws_eks_cluster.eks.endpoint

    cluster_ca_certificate = base64decode(
      aws_eks_cluster.eks.certificate_authority[0].data
    )

    exec = {
      api_version = "client.authentication.k8s.io/v1beta1"
      command     = "aws"

      args = [
        "eks",
        "get-token",
        "--cluster-name",
        aws_eks_cluster.eks.name,
        "--region",
        "ap-south-1"
      ]
    }
  }
}
