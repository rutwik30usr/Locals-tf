


resource "aws_instance" "ec2" {
ami = var.ami_id
instance_type = var.instance_type
tags = {
    Name = local.instance_name
}



}

resource "aws_security_group" "example" {
        name = "example-security-group"
        description = "Example security group"

        dynamic "ingress" {
            for_each = local.ingress_rules
            content {
                description = ingress.value.description
                from_port   = ingress.value.port
                to_port     = ingress.value.port
                protocol    = "tcp"
                cidr_blocks = ["0.0.0.0/0"]
            }
        }

        egress {
            from_port   = 0
            to_port     = 0
            protocol    = "-1"
            cidr_blocks = ["0.0.0.0/0"]
        }
}