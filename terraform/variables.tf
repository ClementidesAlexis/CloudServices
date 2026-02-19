variable "vm_image" {
  description = "Chemin vers l'image .box"
  default     = "https://app.vagrantup.com/ubuntu/boxes/focal64/versions/20201026.0.0/providers/virtualbox.box"
}

variable "host_interface" {
  description = "Nom de l'interface host-only VirtualBox"
  default     = "vboxnet0"
}
