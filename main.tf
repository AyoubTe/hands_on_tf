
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
  # AMI and instance type are defined in variables.tf
  # Ensure the AMI is compatible with the chosen region
  ami           = var.ami # Amazon Linux 2 AMI (HVM), SSD Volume Type
  instance_type = var.instance_type
  key_name      = aws_key_pair.deployer.key_name

  tags = {
    Name = "ExampleInstance"
  }
}

resource "aws_s3_bucket" "example_bucket" {
  # Ensure the bucket name is globally unique
  bucket = var.bucket_name

  tags = {
    Name        = "ExampleBucket"
    Environment = "Dev"
  }
}
