resource "google_compute_disk" "second_disk" {
  name  = var.second_disk_name
  type  = var.second_disk_type
  zone  = var.zone
  size  = var.second_disk_size
}
