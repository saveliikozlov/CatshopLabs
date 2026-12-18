output "proxy" {
  description = "The container the front door routes /<env>/ to."
  value       = docker_container.proxy.name
}

output "copies" {
  description = "The application containers behind the proxy, in upstream order."
  value       = docker_container.app[*].name
}

output "digest" {
  description = "The digest this environment runs. The same value in both environments is what promotion means."
  value       = local.digest
}
