output "url" {
  description = "Base URL where the reverse proxy answers."
  value       = var.public_url != "" ? trimsuffix(var.public_url, "/") : "http://${var.bind_ip}:${var.port}"
}

output "backends" {
  description = "Container names wired into the proxy upstream pool."
  value       = docker_container.web[*].name
}

output "db_password" {
  description = "Generated database password. Hidden in CLI output, stored in plaintext in state."
  value       = random_password.db.result
  sensitive   = true
}
