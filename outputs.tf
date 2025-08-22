output "public_ip_vm01" {
  description = "O endereço IP público da VM 01"
  value       = oci_core_instance.vm01.public_ip
}

output "public_ip_vm02" {
  description = "O endereço IP público da VM 02"
  value       = oci_core_instance.vm02.public_ip
}