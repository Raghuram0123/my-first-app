terraform{
    required_providers{
        aws={
            source = "hashicorp/aws"
        }
    }
}

provider "aws" {
    region = "ap-southeast-2"
}

data "aws_ami" "al2023"{
    most_recent = true
    owners = ["amazon"]
    filter{
        name = "name"
        values = ["al2023-ami-2023*-x86_64"]
    }
}

data "aws_vpc" "default"{
    default = true
}

resource "aws_security_group" "web" {
    name = "hello-app-sg"
    description = "Allow port 500 for the hello app"
    vpc_id = data.aws_vpc.default.id

    ingress{
        from_port = 5000
        to_port = 5000
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

resource "aws_instance" "web" {
    ami = data.aws_ami.al2023.id
    instance_type = "t3.micro"
    vpc_security_group_ids = [aws_security_group.web.id]
    associate_public_ip_address = true
    user_data_replace_on_change = true

    user_data = <<-EOT
    #!/bin/bash
    dnf install -y docker
    systemctl enable --now docker 
    docker run -d --restart always -p 5000:5000 raghuaam/hello-app:latest
    EOT

    tags = {
        Name = "hello-app-server"
    }
}

output "app_url"{
    value = "http://${aws_instance.web.public_ip}:5000"

}