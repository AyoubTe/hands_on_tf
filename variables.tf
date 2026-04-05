variable "ami" {
  type = string
  description = "The Amazon Linux Image"
  default = "ami-0b1b271ba3d0a22d8"
}


variable "instance_type" {
  type = string
  description = "The type of instance to use"
  default = "t3.micro"
}

variable "bucket_name" {
    type = string
    description = "The name of the S3 bucket"
    default = "ayoub-sami-unique-bucket-name-12345"
}
