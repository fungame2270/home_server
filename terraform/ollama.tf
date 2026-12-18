resource "proxmox_virtual_environment_container" "ollama" {
  node_name    = "pve"
  vm_id        = 206
  unprivileged = true

  start_on_boot = true
  started       = true

  features {
    nesting = true
  }

  cpu {
    cores = 3
  }

  memory {
    dedicated = 4096
    swap      = 1024
  }

  disk {
    datastore_id = "local-lvm"
    size         = 30
  }

  operating_system {
    template_file_id = proxmox_virtual_environment_file.debian_ansible_template.id
    type             = "debian"
  }

  initialization {
    hostname = "ollama"

    user_account {
      password = var.lxc_password
      keys = [
        trimspace(file("~/.ssh/id_ed25519.pub"))
      ]
    }

    ip_config {
      ipv4 {
        address = "192.168.30.26/24"
        gateway = "192.168.30.1"
      }
    }
  }

  network_interface {
    name   = "eth0"
    bridge = "vmbr0"
  }

  # NVIDIA GPU passthrough (matches vm-206)
  device_passthrough {
    path = "/dev/nvidia0"
    mode = "0666"
  }

  device_passthrough {
    path = "/dev/nvidiactl"
    mode = "0666"
  }

  device_passthrough {
    path = "/dev/nvidia-modeset"
    mode = "0666"
  }

  device_passthrough {
    path = "/dev/nvidia-uvm"
    mode = "0666"
  }

  device_passthrough {
    path = "/dev/nvidia-uvm-tools"
    mode = "0666"
  }

  device_passthrough {
    path = "/dev/dri/renderD128"
    mode = "0666"
  }

}

output "ollama_ip" {
  value = proxmox_virtual_environment_container.ollama.initialization[0].ip_config[0].ipv4[0].address
}