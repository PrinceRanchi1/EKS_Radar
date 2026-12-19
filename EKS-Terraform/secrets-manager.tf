resource "aws_secretsmanager_secret" "backend" {
  name        = "chandra/backend/secrets"
  description = "Backend application secrets"

  recovery_window_in_days = 7

  tags = {
    Environment = "dev"
    Application = "backend"
  }
}


resource "aws_secretsmanager_secret_version" "backend" {
  secret_id = aws_secretsmanager_secret.backend.id

  secret_string = jsonencode({

    GOOGLE_CLIENT_ID     = var.google_client_id
    GOOGLE_CLIENT_SECRET = var.google_client_secret
    GOOGLE_CALLBACK_URL  = var.google_callback_url

    CODE_GITHUB_CLIENT_ID     = var.code_github_client_id
    CODE_GITHUB_CLIENT_SECRET = var.code_github_client_secret
    CODE_GITHUB_CALLBACK_URL  = var.code_github_callback_url

    MONGODB_STRING = var.mongodb_string
    PORT           = tostring(var.port)
    JWT_SECRET     = var.jwt_secret

    CLOUD_NAME            = var.cloud_name
    CLOUDINARY_CLIENT_KEY = var.cloudinary_client_key
    CLOUDINARY_API_SECRET = var.cloudinary_api_secret

    EMAIL         = var.email
    BREVO_API_KEY = var.brevo_api_key

    FRONTEND_PUBLIC_IP = var.frontend_public_ip
  })
}

