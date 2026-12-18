variable "docker_host" {
  description = "Docker engine endpoint, set as TF_VAR_docker_host by catshop-cert."
  type        = string
}

variable "port" {
  description = "The one host port the roster gave this space, set as TF_VAR_port by catshop-cert."
  type        = number
  default     = 8080
}

variable "bind_ip" {
  description = "Host address the port is bound to. Loopback, because Caddy is the only thing that faces the internet."
  type        = string
  default     = "127.0.0.1"
}

variable "public_url" {
  description = "Where Caddy publishes this space, set as TF_VAR_public_url by catshop-cert."
  type        = string
  default     = ""
}

variable "envs" {
  description = "The environments the front door routes to. Their containers live in their own states; this root only knows the names."
  type        = list(string)
  default     = ["integration", "prod"]
}
