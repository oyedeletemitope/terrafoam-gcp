output "instance_name" {
  description = "Name of the compute instance"
  value       = google_compute_instance.app_server.name
}

output "instance_public_ip" {
  description = "Public IP address of the compute instance"
  value       = google_compute_instance.app_server.network_interface[0].access_config[0].nat_ip
}

output "vpc_name" {
  description = "Name of the VPC network"
  value       = google_compute_network.vpc.name
}

output "subnet_name" {
  description = "Name of the subnet"
  value       = google_compute_subnetwork.subnet.name
}

output "ssh_command" {
  description = "Command to SSH into the instance"
  value       = "gcloud compute ssh ${google_compute_instance.app_server.name} --zone=${var.zone}"
}