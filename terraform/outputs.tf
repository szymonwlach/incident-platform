output "k3s_public_ip" {
  value = aws_instance.k3s.public_ip
}
output "db_endpoint" {
  value = aws_db_instance.main.address
}
output "db_secret_arn" {
  value = aws_db_instance.main.master_user_secret[0].secret_arn

}