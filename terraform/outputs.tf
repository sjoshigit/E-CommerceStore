output "public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.app_server.public_ip
}

output "public_dns" {
  description = "Public DNS of the EC2 instance"
  value       = aws_instance.app_server.public_dns
}

output "frontend_url" {
  description = "URL to access the E-Commerce Frontend"
  value       = "http://${aws_instance.app_server.public_ip}"
}
