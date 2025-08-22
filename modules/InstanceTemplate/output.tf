output "publicit" {
  value = google_compute_instance_template.public_it.id
}

output "privateit" {
  value = google_compute_instance_template.private_it.id
}