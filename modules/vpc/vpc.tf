resource "google_compute_network" "vpcid" {
  name = "sample-app-vpc"
  auto_create_subnetworks = false
}