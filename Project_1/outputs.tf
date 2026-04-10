output "vpc_id" {
  value       = aws_vpc.main.id
  description = "ID of the created VPC"
}

output "public_subnet_id" {
  value       = aws_subnet.public.id
  description = "ID of the public subnet"
}

output "ec2_public_ip" {
  value       = aws_instance.ec2.public_ip
  description = "Public IP of the EC2 instance"
}

output "ec2_private_ip" {
  value       = aws_instance.ec2.private_ip
  description = "Private IP of the EC2 instance"
}