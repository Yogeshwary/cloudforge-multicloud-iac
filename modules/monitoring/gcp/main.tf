resource "google_logging_project_sink" "this" {
  name        = "cloudforge-sink"
  destination = "storage.googleapis.com/${var.bucket_name}"
  filter      = "severity>=ERROR"
}
