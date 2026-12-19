variable "docker_host" {
  type = string
}

variable "public_url" {
  type    = string
  default = ""
}

variable "image" {
  description = "The application image, pinned by digest. Set by the pipeline."
  type        = string
}

variable "db_password" {
  description = "From the environment secret DB_PASSWORD."
  type        = string
  sensitive   = true
}

variable "app_secret" {
  description = "From the environment secret APP_SECRET."
  type        = string
  sensitive   = true
}

variable "cat_greeting" {
  description = "From the environment variable CAT_GREETING."
  type        = string
}

variable "git_sha" {
  type    = string
  default = "unknown"
}
