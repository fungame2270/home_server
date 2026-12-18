terraform {
  required_version = ">= 1.5.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.72.0" # or latest 0.x release
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "proxmox" {
  endpoint = "https://${var.pveip}:8006/"
  username = "root@pam"
  password = var.proxmox_root_password
  insecure = true
}