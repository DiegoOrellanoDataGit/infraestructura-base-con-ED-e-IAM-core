variable "environment" {
  type = string
  description = "Nombre del ambiente"
}

variable "bucket_arn" {
  type = string
  description = "ARN del bucket S3 al que se le aplicaran los permisos acotados"
}

variable "prefix" {
  type = string
  description = "Prefijo/Carpeta especifcica dentro de S3"
  default = "raw-data/"
}