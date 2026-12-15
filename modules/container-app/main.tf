data "azurerm_container_app_environment" "container_app_env" {
  name                = var.container_app_env
  resource_group_name = var.resource_group
}

resource "azurerm_container_app" "container_app" {

  name                         = var.container_app
  container_app_environment_id = data.azurerm_container_app_environment.container_app_env.id
  resource_group_name          = var.resource_group
  revision_mode                = "Single"

  template {
    container {
      name   = "examplecontainerapp"
      image  = "mcr.microsoft.com/k8se/quickstart:latest"
      cpu    = 0.25
      memory = "0.5Gi"
    }
  }
}