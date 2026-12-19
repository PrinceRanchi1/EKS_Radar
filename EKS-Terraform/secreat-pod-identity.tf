
resource "aws_iam_role" "backend_secrets_role" {
  name = "eks-backend-secrets-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "pods.eks.amazonaws.com"
      }

      Action = [
        "sts:AssumeRole",
        "sts:TagSession"
      ]
    }]
  })
}

resource "aws_iam_policy" "backend_secrets_policy" {
  name = "eks-backend-secrets-policy"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Action = [
        "secretsmanager:GetSecretValue",
        "secretsmanager:DescribeSecret"
      ]

      Resource = aws_secretsmanager_secret.backend.arn
    }]
  })
}

resource "aws_iam_role_policy_attachment" "backend_secrets_attach" {
  role       = aws_iam_role.backend_secrets_role.name
  policy_arn = aws_iam_policy.backend_secrets_policy.arn
}


######
resource "aws_eks_pod_identity_association" "backend" {
  cluster_name = aws_eks_cluster.eks.name

  namespace = "vidtrim"

  service_account = "backend-sa"

  role_arn = aws_iam_role.backend_secrets_role.arn

  depends_on = [
    aws_eks_addon.pod_identity,
    aws_iam_role_policy_attachment.backend_secrets_attach
  ]
}


# resource "aws_eks_addon" "secrets_provide11r" {
#   cluster_name = "chandra"

#   addon_name = "aws-secrets-store-csi-driver-provider"

#   depends_on = [
#     aws_eks_addon.pod_identity
#   ]
# }



resource "helm_release" "secrets_store_csi_driver" {
  name       = "secrets-store-csi-driver"
  repository = "https://kubernetes-sigs.github.io/secrets-store-csi-driver/charts"
  chart      = "secrets-store-csi-driver"
  namespace  = "kube-system"

  create_namespace = false

  wait    = true
  timeout = 600

  set = [
    {
      name  = "syncSecret.enabled"
      value = "true"
    },
    {
      name  = "enableSecretRotation"
      value = "true"
    },
    {
      name  = "tokenRequests[0].audience"
      value = "sts.amazonaws.com"
    },
    {
      name  = "tokenRequests[1].audience"
      value = "pods.eks.amazonaws.com"
    }
  ]

  depends_on = [
    aws_eks_addon.pod_identity
  ]
}



resource "helm_release" "secrets_store_csi_driver_provider_aws" {
  name       = "secrets-provider-aws"
  repository = "https://aws.github.io/secrets-store-csi-driver-provider-aws"
  chart      = "secrets-store-csi-driver-provider-aws"
  namespace  = "kube-system"

  wait    = true
  timeout = 600

  set = [
    {
      name  = "secrets-store-csi-driver.install"
      value = "false"
    }
  ]

  depends_on = [
    helm_release.secrets_store_csi_driver
  ]
}
