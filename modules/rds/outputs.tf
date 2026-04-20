output "db_endpoint" {
  value = split(":", aws_db_instance.this.endpoint)[0]
}

output "db_port" {
  value = aws_db_instance.this.port
}
