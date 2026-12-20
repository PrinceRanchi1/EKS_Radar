###########################################################
# OUTPUTS
###########################################################

output "vpc_id" {
  value = aws_vpc.eks_vpc.id
}

output "eks_cluster_name" {
  value = aws_eks_cluster.eks.name
}

output "eks_cluster_endpoint" {
  value = aws_eks_cluster.eks.endpoint
}




output "eks_cluster_version" {
  value = aws_eks_cluster.eks.version
}


output "backend_secret_arn" {
  value = aws_secretsmanager_secret.backend.arn
}

