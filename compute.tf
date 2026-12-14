data "oci_identity_availability_domains" "ads" {
  compartment_id = var.compartment_ocid
}

data "oci_core_images" "ubuntu" {
  compartment_id           = var.compartment_ocid
  operating_system         = "Canonical Ubuntu"
  operating_system_version = "22.04"
  shape                    = "VM.Standard.E2.1.Micro"
  sort_by                  = "TIMECREATED"
  sort_order               = "DESC"
}

resource "oci_core_instance" "vm_flask" {
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[var.vm_ad_index].name
  compartment_id      = var.compartment_ocid
  display_name        = "vm-flask-publica"
  shape               = "VM.Standard.E2.1.Micro"

  source_details {
    source_type             = "image"
    source_id               = data.oci_core_images.ubuntu.images[0].id
    boot_volume_size_in_gbs = 50
  }

  create_vnic_details {
    subnet_id        = oci_core_subnet.public.id
    assign_public_ip = true
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_key
    user_data = base64encode(replace(templatefile("${path.module}/userdata.tpl", {
      app_py_b64  = base64encode(file("${path.module}/app/app.py"))
      index_b64   = base64encode(file("${path.module}/app/templates/index.html"))
      req_b64     = base64encode(file("${path.module}/app/requirements.txt"))
      db_host     = oci_mysql_mysql_db_system.mysql_db.ip_address
      db_user     = oci_mysql_mysql_db_system.mysql_db.admin_username
      db_password = var.mysql_admin_password
    }), "\r", ""))
  }
}