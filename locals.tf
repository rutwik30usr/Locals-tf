locals {
  ingress_rules = [
    {
        port = 80
        description = "Allow HTTP traffic"
    },

    {port = 22
     description = "Allow SSH traffic"
    }
  ]
}


locals {
  
  instance_name ="${terraform.workspace}-instance"

}