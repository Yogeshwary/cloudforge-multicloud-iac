terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

module "iam" {
  source     = "../../../modules/iam/gcp"
  sa_name    = "cloudforge-dev-sa"
  project_id = var.project_id
}

module "network" {
  source   = "../../../modules/network/gcp"
  vpc_name = "cloudforge-vpc"
  region   = "asia-south1"
}

module "storage" {
  source      = "../../../modules/storage/gcp"
  bucket_name = "cloudforge-dev-bucket-123"
  location    = "ASIA"
}

module "monitoring" {
  source      = "../../../modules/monitoring/gcp"
  bucket_name = module.storage.bucket_name
}
