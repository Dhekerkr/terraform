variable "project_name" { type = string }
variable "region" { type = string }
variable "vpc_id" { type = string }
variable "public_subnet_ids" { type = list(string) }
variable "private_subnet_ids" { type = list(string) }
variable "instance_type" { type = string }
variable "path_to_public_key" { type = string }
variable "bucket_name" { type = string }
variable "instance_profile_name" { type = string }
variable "db_host" { type = string }
variable "db_name" { type = string }
variable "db_user" { type = string }
variable "db_password" {
  type      = string
  sensitive = true
}
variable "ses_sender_email" { type = string }
variable "ses_recipient_email" { type = string }
variable "ssh_cidr" { type = string }
