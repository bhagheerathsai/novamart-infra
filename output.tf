output "vpc_id" {
  description = "this is the value of newly created VPC ID"
  value       = aws_vpc.app.id
}

output "subnet_id" {
  value       = aws_subnet.public_subnet1.id
  description = "this is the value of newly created subnet id"
}

output "aws_instance_public_dns" {
  value       = "http://${aws_instance.nginx1.public_dns}:${var.http_port}"
  description = "this is the public dns of nginix server"
}

output "aws_s3_bucket" {
  value = aws_s3_bucket.novamart.bucket
}

output "aws_s3_bucket_region" {
  value = aws_s3_bucket.novamart.region
}