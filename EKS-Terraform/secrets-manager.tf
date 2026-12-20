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



    MONGODB_STRING = var.mongodb_string
    PORT           = tostring(var.port)
    JWT_SECRET     = var.jwt_secret

    CLOUD_NAME            = var.cloud_name
    CLOUDINARY_CLIENT_KEY = var.cloudinary_client_key
    CLOUDINARY_API_SECRET = var.cloudinary_api_secret

    BREVO_API_KEY = var.brevo_api_key
  })
}

