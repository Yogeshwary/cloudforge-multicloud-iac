resource "google_compute_network" "this" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "this" {
  name          = "default"
  ip_cidr_range = "10.10.1.0/24"
  region        = var.region
  network       = google_compute_network.this.id
}
