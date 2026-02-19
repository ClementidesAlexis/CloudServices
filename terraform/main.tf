terraform {
  required_providers {
    virtualbox = {
      source  = "terra-farm/virtualbox"
      version = "0.2.2-alpha.1"
    }
  }
}

# Configuration des VMs
resource "virtualbox_vm" "nodes" {
  count     = 2
  name      = "vm-wordpress-${count.index + 1}"
  image     = "https://app.vagrantup.com/ubuntu/boxes/bionic64/versions/20230607.0.0/providers/virtualbox.box"
  cpus      = 1
  memory    = "1024 mib"

  network_adapter {
    type           = "hostonly"
    host_interface = "vboxnet0" # Vérifiez le nom de votre interface hôte
  }
}

output "ips" {
  value = element(virtualbox_vm.nodes.*.network_adapter.0.ipv4_address, 0)
}