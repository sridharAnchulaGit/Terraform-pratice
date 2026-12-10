provider "aws" {
    region = "us-east-1"
}

variable "ami" {
    type = string
    default = "ami-096ef200a877f36af"
  
}

variable "instance_type" {
    type = map(string)
    default = {
      "dev1" = "t3.micro"
      "qa1" = "t3.small"
      "prod1" = "t3.small"
    }
}

#map(string)
resource "aws_instance" "EC2" {
    for_each = var.instance_type
    ami =var.ami
    instance_type =each.value
    tags = {
      Name =each.key
    }
}

output "serverDetails" {
    value = {
        for env ,instance in aws_instance.EC2:
        env=>{
            ami=instance.ami
            id=instance.id
            type=instance.instance_type
            name=instance.tags["Name"]
            ip=instance.public_ip
        }
    }
  
}



#SECURITY GROUP PRATICE

variable "Vpc" {
    type = string
    default = "vpc-044ca5fa5a39e004f"
}

variable "SG_name" {
    type = map(string)
    default = {
      "dev" = "development sg"
      "prod" = "Production sg"
      "qa" = "Testing sg"
    }
}

resource "aws_security_group" "SG_s" {
    for_each = var.SG_name
    vpc_id =var.Vpc
    name =each.key
    description =each.value
    tags = {
        Name=each.key
    }
}

output "Security_group" {
    value = {
        for x,y in aws_security_group.SG_s:
        x=>{
            id=y.id
            name=y.tags["Name"]
            vpc=y.vpc_id
        }
    }

  
}
