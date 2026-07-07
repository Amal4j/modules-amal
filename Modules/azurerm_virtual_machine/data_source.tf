data "azurerm_subnet" "subnet" {
  for_each             = var.map-nic
  name                 = each.value.subnet
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}
# data "azurerm_key_vault" "kv" {
#   name                = "test-password"
#   resource_group_name = "dxb-rg"
# }
# data "azurerm_key_vault_secret" "username" {
#   name         = "username"
#   key_vault_id = data.azurerm_key_vault.kv.id
# }

# data "azurerm_key_vault_secret" "password" {
#   name         = "password"
#   key_vault_id = data.azurerm_key_vault.kv.id
# }
