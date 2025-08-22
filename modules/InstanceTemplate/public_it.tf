resource "google_compute_instance_template" "public_it" {
  name_prefix = "public-it-"
  machine_type = "e2-small"
  disk {
    source_image = "debian-11"
  }
  network_interface {
    subnetwork = var.private_su
    access_config {
      
    }
  }
  lifecycle {
    create_before_destroy = true
  }
}