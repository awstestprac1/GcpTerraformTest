resource "google_compute_region_instance_group_manager" "private_ig" {
  name = "private-instanceg"
  version {
    instance_template = var.private_instanceT
  }
  base_instance_name = "appserver"
  # target_size = 1
}


resource "google_compute_region_autoscaler" "private_auto_scaler" {
  name = "private-auto-sca"
  autoscaling_policy {
    min_replicas = 1
    max_replicas = 2
  }
  target = google_compute_region_instance_group_manager.private_ig.id
  region = "us-east4"
  
}