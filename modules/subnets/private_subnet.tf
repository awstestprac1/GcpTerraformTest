resource "google_compute_subnetwork" "private_sn" {
  name = "private-subnet"
  network = var.vpcId
  ip_cidr_range = "10.5.0.0/16"
  region = "us-east4"
}