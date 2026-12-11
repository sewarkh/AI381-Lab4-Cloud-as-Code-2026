variable "owner" {
  description = "Your name or GitHub username for resource labels"
  type        = string
}

variable "prefix" {
  description = "Short unique resource prefix"
  type        = string
  default     = "ai381-lab4"
}

variable "image" {
  description = "Local Docker image name"
  type        = string
  default     = "ai381-lab4-api"
}

variable "image_tag" {
  description = "Docker image tag"
  type        = string
  default     = "local"
}

variable "host_port" {
  description = "Host port"
  type        = number
  default     = 8000
}

variable "container_port" {
  description = "Container port"
  type        = number
  default     = 8000
}

variable "memory_mb" {
  description = "Container memory limit in MB"
  type        = number
  default     = 512
}

variable "docker_host" {
  description = "Docker Engine endpoint"
  type        = string
  default     = "npipe:////./pipe/docker_engine"
}
