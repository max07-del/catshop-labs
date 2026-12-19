variable "docker_host" {
  type = string
}

variable "port" {
  type = number
}

variable "bind_ip" {
  type    = string
  default = "127.0.0.1"
}

variable "public_url" {
  type    = string
  default = ""
}

variable "envs" {
  description = "Environments the front door routes to, by path."
  type        = list(string)
  default     = ["integration", "prod"]
}
