locals {
  ad      = data.oci_identity_availability_domains.ads.availability_domains[0].name
  ssh_key = file(var.ssh_public_key_path)
}

data "oci_core_images" "os_latest" {
  compartment_id           = var.compartment_ocid
  operating_system         = var.os_name
  operating_system_version = var.os_version
  shape                    = var.instance_shape
  sort_by                  = "TIMECREATED"
  sort_order               = "DESC"
}

resource "oci_core_instance" "vm01" {
  compartment_id      = var.compartment_ocid
  availability_domain = local.ad
  display_name        = "fvtt-vm01"
  shape               = var.instance_shape

  # Se usar A1 Flex (Arm), descomente e ajuste:
  # dynamic "shape_config" {
  #   for_each = var.instance_shape == "VM.Standard.A1.Flex" ? [1] : []
  #   content {
  #     ocpus        = 1
  #     memory_in_gbs= 6
  #   }
  # }

  create_vnic_details {
    subnet_id        = oci_core_subnet.subnet_public.id
    assign_public_ip = true
    hostname_label   = "afvm01"
  }

  metadata = {
    ssh_authorized_keys = local.ssh_key
  }

  source_details {
    source_type             = "image"
    source_id               = data.oci_core_images.os_latest.images[0].id
    boot_volume_size_in_gbs = var.boot_volume_size_gb
  }
}

resource "oci_core_instance" "vm02" {
  compartment_id      = var.compartment_ocid
  availability_domain = local.ad
  display_name        = "fvtt-vm02"
  shape               = var.instance_shape

  # Se usar A1 Flex (Arm), descomente e ajuste:
  # dynamic "shape_config" {
  #   for_each = var.instance_shape == "VM.Standard.A1.Flex" ? [1] : []
  #   content {
  #     ocpus        = 1
  #     memory_in_gbs= 6
  #   }
  # }

  create_vnic_details {
    subnet_id        = oci_core_subnet.subnet_public.id
    assign_public_ip = true
    hostname_label   = "afvm01"
  }

  metadata = {
    ssh_authorized_keys = local.ssh_key
  }

  source_details {
    source_type             = "image"
    source_id               = data.oci_core_images.os_latest.images[0].id
    boot_volume_size_in_gbs = var.boot_volume_size_gb
  }
}
