output "ec2_ip" {
    value = aws_instance.example.public_ip
    description = "The public IP address of the EC2 instance"
}

output "s3_bucket_name" {
    value = aws_s3_bucket.example_bucket.bucket
    description = "The name of the S3 bucket"
}