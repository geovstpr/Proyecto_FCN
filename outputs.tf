
# IP pública de la máquina virtual Flask
output "flask_public_ip" {
  description = "IP pública de la máquina virtual Flask"
  value       = oci_core_instance.vm_flask.public_ip
}

# OCID de la máquina virtual Flask
output "flask_instance_id" {
  description = "Identificador de la máquina virtual Flask"
  value       = oci_core_instance.vm_flask.id
}

# OCID del sistema MySQL
output "mysql_db_system_id" {
  description = "Identificador del sistema MySQL"
  value       = oci_mysql_mysql_db_system.mysql_db.id
}

# Nombre del sistema MySQL
output "mysql_db_system_name" {
  description = "Nombre del sistema MySQL"
  value       = oci_mysql_mysql_db_system.mysql_db.display_name
}

output "mysql_private_ip" {
  value = oci_mysql_mysql_db_system.mysql_db.ip_address
}

output "mysql_port" {
  value = oci_mysql_mysql_db_system.mysql_db.port
}

output "vm_public_ip" {
  value = oci_core_instance.vm_flask.public_ip
}