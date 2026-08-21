provider "libvirt" {
  uri = "qemu:///system"
}

resource "libvirt_volume" "disk" {
  name = "workflow-demo.qcow2"
  pool = "default"
  target = {
    format = { type = "qcow2" }
  }
  create = {
    content = {
      url = "/var/lib/libvirt/images/base/noble-server-cloudimg-amd64.img"
    }
  }
}

resource "libvirt_domain" "vm" {
  name        = "workflow-demo"
  type        = "kvm"
  memory      = 512
  memory_unit = "MiB"
  vcpu        = 1

  os = {
    type         = "hvm"
    type_arch    = "x86_64"
    type_machine = "q35"
  }

  devices = {
    disks = [
      {
        source = {
          file = { file = libvirt_volume.disk.path }
        }
        target = {
          dev = "vda"
          bus = "virtio"
        }
      }
    ]
    interfaces = [
      {
        model  = { type = "virtio" }
        source = { network = { network = "default" } }
      }
    ]
  } 
}

resource "libvirt_network" "network" {
  count = 2
  name = "vm-network-${count.index}"

  lifecycle {
    prevent_destroy = false
  }
}


resource "libvirt_pool" "pool" {
  for_each = (var.environments)
  name = "vm-pools-${each.key}"
  type = "dir"
  target = {
    path = "/var/lib/libvirt/images/poo-test/${each.key}"
  }

   lifecycle {
    create_before_destroy = true
  }
}
