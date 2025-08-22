resource "google_compute_region_instance_group_manager" "public_ig" {
  name = "public-instanceg"
  version {
    instance_template = var.public_instanceT
  }
  base_instance_name = "webserver"
  target_size = 1

}

