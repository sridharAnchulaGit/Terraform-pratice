provider "aws" {
    region = "us-east-1"
}


variable "ami" {
    type = string
    default = "ami-096ef200a877f36af" 
}

variable "instance" {
  type =map(object({
    instance_type = string
  }))

  default = {
    dev2 = { instance_type="t3.small" }
    qa2 = {instance_type="t3.micro"}
    prod2 ={instance_type="t3.small"}
  }
}

#Map(Object)
resource "aws_instance" "EC2" {
    for_each = var.instance
  ami =var.ami
  instance_type =each.value.instance_type
  tags = {
    Name=each.key
  }
}

output "ServerDetails" {
    value = {
        for env,instance in aws_instance.EC2:
        env=>{
            id=instance.id
            ami=instance.ami
            type=instance.instance_type
            name=instance.tags["Name"]
            ip=instance.public_ip
        }
    }
}