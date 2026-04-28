###cloud vars
variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
  default = "b1gj4267eqa8nhcdjka9"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
  default = "b1gs2kftghrh9vu74phs"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "vm_web_default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network & subnet name"
}

variable "vm_web_OSName" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "Distr OS"
}

variable "vm_web_name" {
  type        = string
  default     = "netology-develop-platform-web"
  description = "VM Name"
}

variable "vm_web_platform_id" {
  type        = string
  default     = "standard-v2"
  description = "Platform ID"
}

variable "vm_web_user" {
  type        = string
  default     = "ubuntu"
  description = "User OS"
}

variable "vm_web_preemptible" {
  type        = bool
  default     = true
  description = "Preemptible"
}

variable "vm_web_nat" {
  type        = bool
  default     = false
  description = "NAT"
}

variable "vms_resources" {
  type = map(object({
    cores = number
    memory = number
    core_fraction = number
  }))
}

variable "vms_metadata" {
  type = map(object({
    serial-port-enable = number
    ssh-keys = string
  }))
}


variable "test" {
  type        = list(map(list(string)))
}

# variable "vm_web_serial-port-enable" {
#   type        = number
#   default     = 1
#   description = "Serial port"
# }

# variable "vm_web_instance_resources" {
#     type = object({
#       cores = number
#       memory = number
#       core_fraction = number
#     })

#     default = {
#       cores = 2
#       memory = 1
#       core_fraction = 5
#     }
# }

###ssh vars

# variable "vms_ssh_root_key" {
#   type        = string
#   default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG6xz86a/cvWkkIkvWlzLzBEZQUhkPy2zlgf1hW8aLyk"
#   description = "ssh-keygen -t ed25519"
# }
