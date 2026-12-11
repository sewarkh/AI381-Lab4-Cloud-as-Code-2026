output "app_url" {
  description = "Local API URL"
  value       = "http://localhost:${var.host_port}"
}

output "health_url" {
  description = "Local API health endpoint"
  value       = "http://localhost:${var.host_port}/health"
}

output "container_name" {
  value = docker_container.api.name
}

output "network_name" {
  value = docker_network.lab.name
}
