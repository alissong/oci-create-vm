variable "tenancy_ocid" {
  type        = string
  description = "OCID da tenancy (raiz), usado para listar Availability Domains"
}

variable "compartment_ocid" {
  type        = string
  description = "OCID do compartment onde os recursos serão criados"
}

variable "ssh_public_key_path" {
  type        = string
  description = "Caminho da chave pública para SSH (ex.: ~/.ssh/id_rsa.pub)"
}

variable "vcn_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "instance_shape" {
  type    = string
  default = "VM.Standard.E2.1.Micro" # Always Free (AMD) – ou VM.Standard.A1.Flex
}

variable "boot_volume_size_gb" {
  type    = number
  default = 50
}

variable "os_name" {
  type    = string
  default = "Canonical Ubuntu" # ou "Oracle Linux"
}

variable "os_version" {
  type    = string
  default = "22.04" # ou "9" para Oracle Linux
}

# Só se for usar A1 Flex (Arm)
variable "a1_ocpus" {
  type    = number
  default = 1
}

variable "a1_memory" {
  type    = number
  default = 6
}
