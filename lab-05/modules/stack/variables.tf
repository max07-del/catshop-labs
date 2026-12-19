variable "name" {
  description = "Environment name: integration or prod."
  type        = string
}

variable "image" {
  description = "The application image, pinned by digest."
  type        = string

  validation {
    condition     = can(regex("@sha256:[0-9a-f]{64}$", var.image))
    error_message = "The image must be pinned by digest (…@sha256:<64 hex>), never by tag."
  }
}

variable "edge_network" {
  description = "The front door's network, which this environment's proxy joins."
  type        = string
  default     = "edge"
}

variable "copies" {
  type    = number
  default = 2
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "app_secret" {
  type      = string
  sensitive = true
}

variable "cat_greeting" {
  type = string
}

variable "log_level" {
  type = string
}

variable "cats_per_page" {
  type = number
}

variable "git_sha" {
  type    = string
  default = "unknown"
}
