# Returnerer navnet på ressursgruppen
output "resource_group_name" {
  description = "Navnet på ressursgruppen som ble opprettet"
  value       = azurerm_resource_group.rg.name
}

# Returnerer det felles navneprefikset
output "name_prefix" {
  description = "Navneprefikset alle ressursene deler"
  value       = local.name_prefix
}

# Henter subnettets ID fra nettverksmodulen
output "subnet_id" {
  description = "ID-en til subnettet opprettet av nettverksmodulen"
  value       = module.network.subnet_id
}