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
  project = "loja-veloz-producao"
  region  = "us-central1"
}

resource "google_compute_network" "vpc_network" {
  name                    = "loja-veloz-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "vpc_subnet" {
  name          = "loja-veloz-subnet-k8s"
  ip_cidr_range = "10.0.0.0/24"
  region        = "us-central1"
  network       = google_compute_network.vpc_network.id
}

resource "google_container_cluster" "k8s_cluster" {
  name     = "loja-veloz-kubernetes-cluster"
  location = "us-central1-a"

  network    = google_compute_network.vpc_network.name
  subnetwork = google_compute_subnetwork.vpc_subnet.name

  ip_allocation_policy {}

  initial_node_count = 3

  node_config {
    machine_type = "e2-standard-2"
    
    oauth_scopes = [
      "https://www.googleapis.com/auth/logging.write",
      "https://www.googleapis.com/auth/monitoring",
      "https://www.googleapis.com/auth/devstorage.read_only"
    ]

    labels = {
      ambiente = "producao"
    }
  }
}
