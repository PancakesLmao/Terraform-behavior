resource "google_compute_instance" "vm" {
  name         = var.vm_name
  machine_type = var.machine_type
  zone         = var.zone
  allow_stopping_for_update = true

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = var.boot_disk_size
      type  = var.boot_disk_type
    }
  }

  attached_disk {
    source = google_compute_disk.second_disk.id
  }

  network_interface {
    network    = google_compute_network.vpc.id
    subnetwork = google_compute_subnetwork.subnet.id

    access_config {}
  }
}

resource "google_compute_instance" "unplanned_vm" {
  name         = "unplanned-vm"
  machine_type = "e2-medium"
  zone         = "us-central1-a"
  allow_stopping_for_update = true
  tags                      = ["http-server", "https-server"]
  key_revocation_action_type = "NONE"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-13"
      size  = 56
      type  = "pd-balanced"
    }
  }

  network_interface {
    network    = google_compute_network.vpc.id
    subnetwork = google_compute_subnetwork.subnet.id

    access_config {
      network_tier = "STANDARD"
    }
  }
}

