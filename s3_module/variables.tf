variable "bucket_prefix" {
  description = "Prefijo del nombre del bucket S3"
  type        = string
  default     = "mi-bucket"
}

variable "environment" {
  description = "Ambiente de despliegue"
  type        = string
  default     = "dev"
}
