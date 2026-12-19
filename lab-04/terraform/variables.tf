variable "docker_host" {
  description = "Docker engine to talk to. The workflow sets TF_VAR_docker_host."
  type        = string
}

variable "port" {
  description = "Host port the proxy publishes on. Given by the workflow."
  type        = number
}

variable "bind_ip" {
  description = "Host address the proxy binds to. Given by the workflow."
  type        = string
  default     = "127.0.0.1"
}

variable "public_url" {
  description = "Public URL of this space. Given by the workflow."
  type        = string
  default     = ""
}

variable "web_count" {
  description = "How many web copies sit behind the proxy."
  type        = number
  default     = 2
}
