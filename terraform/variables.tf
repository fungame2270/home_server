variable "pve_endpoint" {
  type        = string
  description = "The Proxmox API URL (e.g., https://192.168.1.100:8006)"
}

variable "pve_token_id" {
  type        = string
  description = "The Proxmox API token ID (e.g., terraform@pve!tf-token)"
}

variable "pve_token_secret" {
  type        = string
  description = "The Proxmox API token UUID secret"
  sensitive   = true
}

variable "lxc_password" {
  type        = string
  description = "Root password for LXC containers"
  sensitive   = true
}

variable "domain" {
  type        = string
  description = "Domain of infrastructure"
  sensitive   = false
}

variable "email" {
  type        = string
  description = "Email for certbot"
  sensitive   = false
}

variable "pveip" {
  type        = string
  description = "ip of pve"
  sensitive   = false
}

variable "proxmox_root_password" {
  type        = string
  description = "pve root password"
  sensitive   = true
}