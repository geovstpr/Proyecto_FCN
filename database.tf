
resource "oci_mysql_mysql_db_system" "mysql_db" {
  compartment_id      = var.compartment_ocid
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[var.db_ad_index].name

  display_name = "mysql-proyecto"
  shape_name   = "MySQL.Free"
  subnet_id    = oci_core_subnet.private.id

  admin_username = "adminmysql"
  admin_password = var.mysql_admin_password

  data_storage_size_in_gb = 50
  is_highly_available     = false
}
