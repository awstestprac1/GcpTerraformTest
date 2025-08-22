resource "google_compute_subnetwork" "public_sn" {
  name = "public-subnet"
  network = var.vpcId
  ip_cidr_range = "10.2.0.0/16"
  region = "us-east4"
}