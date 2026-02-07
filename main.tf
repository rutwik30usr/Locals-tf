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

resource "null_resource" "exsicute_command" {
    depends_on = [ aws_instance.ec2 ]

    provisioner "remote-exec" {
        inline = [
            "echo Hello, World! > /tmp/hello.txt"
        ]

        connection {
            type        = "ssh"
            host        = aws_instance.ec2.public_ip
            user        = "ec2-user"
            private_key = file("~/.ssh/id_rsa")
        }
      
    }
 
  
}


resource "null_resource" "ec" {
    depends_on = [ aws_instance.ec2 ]

    provisioner "local-exec" {
        command = "echo ${aws_instance.ec2.public_ip} > public_ip.txt"

      
    }


  
}

resource "null_resource" "name" {
    depends_on = [ aws_instance.ec2 ]

    provisioner "file" {
        source      = "public_ip.txt"
        destination = "public_ip.txt"
      
    }
  
}