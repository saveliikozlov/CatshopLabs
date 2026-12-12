# No default on purpose. A local Docker socket path fails in CI.
variable "docker_host" {
  type        = string
  description = "Docker daemon endpoint, passed as TF_VAR_docker_host."
}

variable "port" {
  type        = number
  description = "Host port where the reverse proxy listens."
  default     = 8080
}

variable "bind_ip" {
  type        = string
  description = "Host IP address where the reverse proxy binds."
  default     = "127.0.0.1"
}

variable "public_url" {
  type        = string
  description = "Public base URL served by the course proxy, passed as TF_VAR_public_url."
  default     = ""
}

variable "name" {
  type        = string
  description = "Prefix applied to every resource in this stack."
  default     = "catshop"
}

variable "replicas" {
  type        = number
  description = "Number of web server containers behind the proxy."
  default     = 2

  validation {
    condition     = var.replicas >= 2
    error_message = "At least two replicas are required for load balancing and failover."
  }
}
