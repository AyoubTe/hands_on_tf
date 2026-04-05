
terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Since I am using a terraform user with only cli access 
# I created a key pair and added the public key to the terraform user
resource "aws_key_pair" "deployer" {
  key_name   = "ec2-key"
  public_key = file("./keys/ec2-key.pub")
}

resource "aws_instance" "example" {
  ami           = "ami-0b1b271ba3d0a22d8" # Amazon Linux 2 AMI (HVM), SSD Volume Type
  instance_type = "t3.micro"
  key_name      = aws_key_pair.deployer.key_name

  count = 2

  tags = {
    Name = "ExampleInstance"
  }
}

