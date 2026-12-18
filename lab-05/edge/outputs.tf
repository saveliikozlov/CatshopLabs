output "network" {
  description = "Handed to each environment root as var.edge_network. A variable, not a remote-state lookup, so the three states stay independent."
  value       = docker_network.edge.name
}

output "url" {
  description = "Where the front door answers."
  value       = var.public_url != "" ? trimsuffix(var.public_url, "/") : "http://${var.bind_ip}:${var.port}"
}
