data "azurerm_resource_group" "obtener_grupo" {
  name = var.resource_group
}

module "container-app" {

  for_each = var.container_apps

  source            = "./modules/container-app"
  resource_group    = var.resource_group
  container_app     = each.value.container_app_name
  container_app_env = var.container_app_env
}