output "vm_name" {
  value = libvirt_domain.vm.name
}

output "disk_name" {
  value = libvirt_volume.disk.name
}
