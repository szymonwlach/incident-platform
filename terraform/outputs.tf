output "k3s_public_ip" {
  value = aws_instance.k3s.public_ip
}