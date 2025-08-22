output "public_subnet" {
  value = google_compute_subnetwork.public_sn.id
}

output "private_subnet" {
  value = google_compute_subnetwork.private_sn.id
}