
# Buscar los dominios de disponibilidad de la región
data "oci_identity_availability_domains" "ads" {
  compartment_id = var.compartment_ocid
}

# Buscar una imagen compatible de Ubuntu 20.04 para Ampere
data "oci_core_images" "ubuntu_20" {
  compartment_id           = var.compartment_ocid
  operating_system         = "Canonical Ubuntu"
  operating_system_version = "20.04"
  shape                    = "VM.Standard.A1.Flex"
  sort_by                  = "TIMECREATED"
  sort_order               = "DESC"
}

# Máquina virtual pública para Flask
resource "oci_core_instance" "vm_flask" {
  compartment_id      = var.compartment_ocid
  availability_domain = data.oci_identity_availability_domains.ads.availability_domains[var.vm_ad_index].name

  display_name = "vm-flask-publica"
  shape        = "VM.Standard.A1.Flex"

  shape_config {
    ocpus         = 1
    memory_in_gbs = 6
  }

  source_details {
    source_type             = "image"
    source_id               = data.oci_core_images.ubuntu_20.images[0].id
    boot_volume_size_in_gbs = 50
    boot_volume_vpus_per_gb = 10
  }

  create_vnic_details {
    subnet_id        = oci_core_subnet.public.id
    assign_public_ip = true
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_key
  }
}
