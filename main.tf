resource "aws_instance" "col_ec2_nginx" {
  ami = var.col_ami["ubuntu"]
  instance_type = var.col_inst_type["web"]
  key_name = var.col_keypair_name
  security_groups = var.col_sg
  subnet_id = var.col_pub_sub
  user_data = file("user_data_nginx_script.sh")
  associate_public_ip_address = true

  tags = {
    "Name" = "col-terraform-ec2-nginx-webserver-01"
  }
}