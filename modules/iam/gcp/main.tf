resource "google_service_account" "this" {
  account_id   = var.sa_name
  display_name = "CloudForge Service Account"
}

resource "google_project_iam_member" "viewer" {
  project = var.project_id
  role    = "roles/viewer"
  member  = "serviceAccount:${google_service_account.this.email}"
}
