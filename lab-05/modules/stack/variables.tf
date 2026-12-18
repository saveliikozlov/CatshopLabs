variable "env" {
  description = "integration or prod. Names every container, network and volume of this environment."
  type        = string
}

variable "image" {
  description = "The application image, pinned by digest: ghcr.io/owner/repo@sha256:... Both environments receive the same value."
  type        = string

  validation {
    condition     = can(regex("@sha256:[0-9a-f]{64}$", var.image))
    error_message = "Pin the image by digest. A tag is a pointer somebody can move, and then prod is not what integration ran."
  }
}

variable "replicas" {
  description = "Copies of the application behind this environment's proxy."
  type        = number
  default     = 2

  validation {
    condition     = var.replicas >= 2
    error_message = "Two copies at least: one copy cannot show that the proxy balances."
  }
}

variable "edge_network" {
  description = "The network the front door owns (lab-05/edge). This environment's proxy joins it, and nothing else of this environment does."
  type        = string
}

variable "db_password" {
  description = "From this environment's DB_PASSWORD secret."
  type        = string
  sensitive   = true
}

variable "app_secret" {
  description = "From this environment's APP_SECRET secret."
  type        = string
  sensitive   = true
}

variable "cat_greeting" {
  description = "From this environment's CAT_GREETING variable."
  type        = string
}

variable "log_level" {
  description = "Not secret, set per environment in its terraform.tfvars."
  type        = string
}

variable "cats_per_page" {
  description = "Not secret, set per environment in its terraform.tfvars."
  type        = number
}
