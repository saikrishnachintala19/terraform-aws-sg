resource "aws_security_group" "allow_tls" {
  name        = local.final_sg_name
  # var.sg_name must match variable "sg_name" in variables.tf.
  description = "Allow TLS inbound traffic to ${var.sg_name}"
  vpc_id      = var.vpc_id
  
  egress {
    description      = "Allow all outbound traffic"
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = merge(var.sg_tags,local.common_tags)
}