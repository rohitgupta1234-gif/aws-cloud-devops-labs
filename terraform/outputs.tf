output "vpc_id" {
  description = "ID of the lab VPC"
  value       = aws_vpc.lab_vpc.id
}

output "public_subnet_id" {
  description = "ID of the lab subnet"
  value       = aws_subnet.public_subnet.id
}
