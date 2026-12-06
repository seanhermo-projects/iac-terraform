# Mottar navneprefikset fra root-modulen
variable "name_prefix" {
  description = "Felles navneprefiks for nettverksressursene"
  type        = string
}

# Mottar Azure-regionen fra root-modulen
variable "location" {
  description = "Azure-region for nettverksressursene"
  type        = string
}

# Mottar navnet på ressursgruppen fra root-modulen
variable "resource_group_name" {
  description = "Navnet på ressursgruppen"
  type        = string
}