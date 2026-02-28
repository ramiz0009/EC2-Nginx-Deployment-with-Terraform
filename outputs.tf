# ============================================================
# outputs.tf — Output values
# ============================================================

output "instance_public_ip" {
  description = "Public IP address of the Nginx EC2 instance"
  value       = aws_instance.nginx_server.public_ip
}

output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.nginx_server.id
}

output "nginx_url" {
  description = "URL to access the Nginx web server"
  value       = "http://${aws_instance.nginx_server.public_ip}"
}
