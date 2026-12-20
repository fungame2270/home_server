resource "proxmox_virtual_environment_container" "voice" {
  node_name    = "pve"
  vm_id        = 207
  unprivileged = true

  start_on_boot = true
  started       = true

  features {
    nesting = true
  }

  cpu {
    cores = 2
  }

  memory {
    dedicated = 2048
    swap      = 1024
  }

  disk {
    datastore_id = "local-lvm"
    size         = 15
  }

  operating_system {
    template_file_id = proxmox_virtual_environment_file.debian_ansible_template.id
    type             = "debian"
  }

  initialization {
    hostname = "voice"

    user_account {
      password = var.lxc_password
      keys = [
        trimspace(file("~/.ssh/id_ed25519.pub"))
      ]
    }

    ip_config {
      ipv4 {
        address = "192.168.30.27/24"
        gateway = "192.168.30.1"
      }
    }
  }

  network_interface {
    name   = "eth0"
    bridge = "vmbr0"
  }

  # NVIDIA GPU passthrough (for faster-whisper)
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

  # Uncomment if you're attaching device_passthrough via pct / root outside the API token
  # lifecycle {
  #   ignore_changes = [device_passthrough]
  # }
}

output "voice_ip" {
  value = proxmox_virtual_environment_container.voice.initialization[0].ip_config[0].ipv4[0].address
}