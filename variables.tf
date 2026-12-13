variable "compartment_ocid" {
  description = "OCID del compartment (en este caso, el raiz)"
  type        = string
}

variable "region" {
  type    = string
  default = "us-phoenix-1"
}

variable "config_profile" {
  type    = string
  default = "DEFAULT"
}

variable "vcn_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

# Se usan en el turno 2
variable "ssh_public_key" {
  type    = string
  default = null
}

variable "mysql_admin_password" {
  type      = string
  sensitive = true
  default   = null
}

variable "ssh_allowed_cidrs" {
  description = "IPs con permiso SSH, formato x.x.x.x/32"
  type        = list(string)
}

variable "vm_ad_index" {
  type    = number
  default = 0
}

variable "db_ad_index" {
  type    = number
  default = 0
}