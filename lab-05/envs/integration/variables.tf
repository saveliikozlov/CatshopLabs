variable "docker_host" {
  description = "Set as TF_VAR_docker_host by catshop-cert."
  type        = string
}

variable "image" {
  description = "Set by the pipeline from the resolve job: one digest, the same for both environments."
  type        = string
}

variable "edge_network" {
  description = "The network lab-05/edge creates. Must be applied first."
  type        = string
  default     = "edge"
}

variable "db_password" {
  description = "This environment's DB_PASSWORD secret."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.db_password) >= 16
    error_message = "DB_PASSWORD is missing or shorter than 16 characters. Set it on the GitHub Environment, not on the repository."
  }
}

variable "app_secret" {
  description = "This environment's APP_SECRET secret."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.app_secret) >= 16
    error_message = "APP_SECRET is missing or shorter than 16 characters. Set it on the GitHub Environment, not on the repository."
  }
}

variable "cat_greeting" {
  description = "This environment's CAT_GREETING variable."
  type        = string

  validation {
    condition     = length(var.cat_greeting) > 0
    error_message = "CAT_GREETING is empty. Set it as a variable on the GitHub Environment."
  }
}

variable "log_level" {
  type = string
}

variable "cats_per_page" {
  type = number
}

variable "registry_username" {
  description = "Who pulls from GHCR: the workflow's actor."
  type        = string
  default     = ""
}

variable "registry_password" {
  description = "This run's GITHUB_TOKEN. Empty for a public package."
  type        = string
  default     = ""
  sensitive   = true
}
