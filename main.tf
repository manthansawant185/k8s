terraform {
  required_providers {
    aws = {
      version = "~>6.0"
      source  = "hashicorp/aws"
    }
  }
}
provider "aws" {
  region = "ap-south-1"

}

output "instance_ip" {
    value = aws_instance.k8s_instance.public_ip
}