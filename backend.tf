#terraform {
#  backend "s3" {
#    bucket                      = "vms-states"
#    key                         = "terraform.tfstate"
#    region                      = "grjch3fb6wwr"
#    endpoint                    = "https://grjch3fb6wwr.compat.objectstorage.sa-saopaulo-1.oraclecloud.com"
#    skip_region_validation      = true
#    skip_credentials_validation = true
#    skip_metadata_api_check     = true
#    force_path_style            = true
#  }
#}