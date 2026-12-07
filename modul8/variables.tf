# Definerer studentens unike kortnavn
variable "kortnavn" {
  description = "Ditt unike kortnavn. Brukes som prefiks i alle ressursnavn."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{3,8}$", var.kortnavn))
    error_message = "Kortnavn må være 3-8 tegn og kun inneholde små bokstaver og tall."
  }
}

# Definerer prosjektnavnet
variable "project" {
  description = "Kort prosjektnavn brukt i ressursnavn"
  type        = string
  default     = "iac"

  validation {
    condition     = length(var.project) <= 10
    error_message = "Prosjektnavnet kan ikke være lengre enn 10 tegn."
  }
}

# Definerer regionen for Azure-ressursene
variable "location" {
  description = "Azure-region for ressursene"
  type        = string
  default     = "westeurope"
}