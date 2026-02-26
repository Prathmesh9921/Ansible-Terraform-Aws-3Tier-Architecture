## Print Proxy server IP
output "public_ip" {
  value = aws_instance.proxy-server.public_ip
}

output "private_ip_proxy" {
  value = aws_instance.proxy-server.private_ip
  
}

## Print Application server IP
output "private_ip_app" {
  value = aws_instance.application-server.private_ip
}

## Print DB server IP
output "private_ip_db" {
  value = aws_instance.DB-server.private_ip
}


