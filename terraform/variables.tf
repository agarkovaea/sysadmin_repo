variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Yandex Folder ID"
  type        = string
}

variable "zone" {
  description = "Availability zone"
  type        = string
  default     = "ru-central1-d"
}

variable "vm_count" {
  description = "Number of virtual machines"
  type        = number
  default     = 3
}

variable "ssh_user" {
  description = "SSH user for VMs"
  type        = string
  default     = "agarkovaea"
}

variable "vm_cores" {
  description = "CPU cores"
  type        = number
  default     = 2
}

variable "vm_memory" {
  description = "RAM in GB"
  type        = number
  default     = 2
}

variable "disk_size" {
  description = "Boot disk size in GB"
  type        = number
  default     = 20
}
