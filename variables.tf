variable "resource_group" {
  type        = string
  description = "Grupo de recurso"
}

variable "container_app" {
  type        = string
  description = "Container App a desplegar"
}

variable "container_app_env" {
  type        = string
  description = "Container App Env"
}

variable "container_apps" {
  type = map(object({
    container_app_name = string
  }))
}