output "vpc_id" {
  description = "ID de la VPC"
  value       = aws_vpc.main.id
}

output "subnet_publica_1_id" {
  description = "ID de la Subnet Pública 1"
  value       = aws_subnet.publica_1.id
}

output "subnet_publica_2_id" {
  description = "ID de la Subnet Pública 2"
  value       = aws_subnet.publica_2.id
}

output "subnet_privada_1_id" {
  description = "ID de la Subnet Privada 1"
  value       = aws_subnet.privada_1.id
}

output "subnet_privada_2_id" {
  description = "ID de la Subnet Privada 2"
  value       = aws_subnet.privada_2.id
}
