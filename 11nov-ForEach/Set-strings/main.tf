provider "aws" {
    region = "us-east-1"
}

variable "ami_id" {
    type = string
    default = "ami-096ef200a877f36af"
  
}
variable "instance_type" {
    type = string
    default = "t3.micro"
  
}

variable "environment" {
    type = set(string)
    default = [ "dev", "qa", "prod" ]
  
}
#set(string)
resource "aws_instance" "Ec2" {
    for_each = var.environment
    ami =var.ami_id
    instance_type =var.instance_type
    tags = {
      Name=each.key
    }
}

output "serverDetails" {
    value = {
        for env , instance in aws_instance.Ec2:
        env=>{
            id=instance.id
            ami=instance.ami
            type=instance.instance_type
            name=instance.tags["Name"]
        }
    }
  
}




#IAM ROLE PRATICING

variable "user_name" {
    type = set(string)
    default = [ "prod", "qa", "dev" ]
}

resource "aws_iam_user" "role" {
    for_each = var.user_name
    name =each.key
}

output "iam_output" {
    value = {
        for x,y in aws_iam_user.role:
        x=>{
            arn=y.arn
            name=y.name
            id=y.id
        }
    }
}