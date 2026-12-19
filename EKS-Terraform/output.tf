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

output "eks_admin_ec2_public_ip" {
  value = aws_instance.eks.public_ip
}

output "eks_admin_ec2_private_ip" {
  value = aws_instance.eks.private_ip
}

output "eks_admin_role_arn" {
  value = aws_iam_role.eks_admin_role.arn
}

output "eks_cluster_version" {
  value = aws_eks_cluster.eks.version
}


output "backend_secret_arn" {
  value = aws_secretsmanager_secret.backend.arn
}

