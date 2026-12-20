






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


variable "brevo_api_key" {
  type      = string
  sensitive = true
}
