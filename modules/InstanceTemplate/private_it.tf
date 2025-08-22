resource "google_compute_instance_template" "private_it" {
  name_prefix = "private-it-"
  machine_type = "e2-small"
  disk {
    source_image = "debian-11"
  }
  network_interface {
    subnetwork = var.private_su
  }
}