provider "google" {
  credentials = file("C:/Users/alexc/Downloads/terraform_1.14.0_windows_amd64/terraform-sa.json")  
  project     = "playground-s-11-ac1f93ca"
  region      = "europe-west1"
  zone        = "europe-west1-b"
}

# Réseau par défaut (optionnel si déjà existant)
resource "google_compute_network" "vpc_network" {
  name = "terraform-network"
}

# Sous-réseau
resource "google_compute_subnetwork" "subnet" {
  name          = "terraform-subnet"
  ip_cidr_range = "10.0.0.0/24"
  region        = "europe-west1"
  network       = google_compute_network.vpc_network.id
}

# VM e2-micro
resource "google_compute_instance" "vm_e2_micro" {
  name         = "vm-clementides-alexis"
  machine_type = "e2-micro"
  zone         = "europe-west1-b"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"   # ou "ubuntu-os-cloud/ubuntu-2004-lts"
    }
  }

  network_interface {
    network    = google_compute_network.vpc_network.id
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {}   # attribue une IP publique
  }

 

  tags = ["web", "dev"]
}
