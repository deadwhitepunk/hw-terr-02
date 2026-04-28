output "instances" {
  description = "Summary of all created compute instances"
  value = {
    vm_web_platform = {
      name        = yandex_compute_instance.vm_web_platform.name
      external_ip   = yandex_compute_instance.vm_web_platform.network_interface.0.nat_ip_address
      fqdn = yandex_compute_instance.vm_web_platform.fqdn
    }
    vm_db_platform = {
      name        = yandex_compute_instance.vm_db_platform.name
      external_ip   = yandex_compute_instance.vm_db_platform.network_interface.0.nat_ip_address
      fqdn = yandex_compute_instance.vm_db_platform.fqdn
    }
  }
}