output "vpc_id" {
  description = "ID de la VPC creada"
  value       = module.vpc.vpc_id
}

output "subnet_publica_1_id" {
  description = "ID de la Subnet Pública 1"
  value       = module.vpc.subnet_publica_1_id
}

output "subnet_publica_2_id" {
  description = "ID de la Subnet Pública 2"
  value       = module.vpc.subnet_publica_2_id
}

output "subnet_privada_1_id" {
  description = "ID de la Subnet Privada 1"
  value       = module.vpc.subnet_privada_1_id
}

output "subnet_privada_2_id" {
  description = "ID de la Subnet Privada 2"
  value       = module.vpc.subnet_privada_2_id
}

output "ec2_public_ip" {
  description = "IP pública de la instancia EC2"
  value       = module.ec2.ec2_public_ip
}

output "ec2_instance_id" {
  description = "ID de la instancia EC2"
  value       = module.ec2.ec2_instance_id
}

output "s3_bucket_name" {
  description = "Nombre del bucket S3"
  value       = module.s3.s3_bucket_name
}
