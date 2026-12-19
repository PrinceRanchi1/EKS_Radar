
variable "google_client_id" {
  type      = string
  sensitive = true
}

variable "google_client_secret" {
  type      = string
  sensitive = true
}

variable "google_callback_url" {
  type      = string
  sensitive = true
}

variable "code_github_client_id" {
  type      = string
  sensitive = true
}

variable "code_github_client_secret" {
  type      = string
  sensitive = true
}

variable "code_github_callback_url" {
  type      = string
  sensitive = true
}

variable "mongodb_string" {
  type      = string
  sensitive = true
}

variable "port" {
  type    = number
  default = 3600
}

variable "jwt_secret" {
  type      = string
  sensitive = true
}

variable "cloud_name" {
  type = string
}

variable "cloudinary_client_key" {
  type      = string
  sensitive = true
}

variable "cloudinary_api_secret" {
  type      = string
  sensitive = true
}

variable "email" {
  type = string
}

variable "brevo_api_key" {
  type      = string
  sensitive = true
}

variable "frontend_public_ip" {
  type      = string
  sensitive = true
}