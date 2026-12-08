# oci-create-vm

Terraform project to provision a virtual machine on Oracle Cloud Infrastructure, with network, compute and automated setup through GitHub Actions.

## What it creates

- Virtual cloud network and subnet
- Compute instance
- Remote state configuration
- GitHub Actions workflows to deploy, set up and destroy the environment

## Usage

1. Copy `terraform.tfvars.example` to `terraform.tfvars` and fill in your own tenancy, user and compartment OCIDs, region and fingerprint. Never commit real credentials.
2. Run `terraform init` and `terraform plan`.
3. Run `terraform apply` to create the resources.

## Notes

This is a personal lab project for studying Oracle Cloud and Terraform. Resource shapes were chosen with the free tier in mind.
