# Mottar navneprefikset fra root-modulen
variable "name_prefix" {
  description = "Felles navneprefiks for nettverksressursene"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]{3,20}$", var.name_prefix))
    error_message = "name_prefix kan bare inneholde små bokstaver, tall og bindestrek (3–20 tegn)."
  }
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

variable "ssh_source_prefix" {
  type        = string
  description = "Hvor SSH (port 22) er tillatt fra. Aldri \"*\"."
  default     = "VirtualNetwork"
}