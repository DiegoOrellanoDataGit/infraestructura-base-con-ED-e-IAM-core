variable "aws_region" {
  type = string
  description = "Region AWS donde se encuentra el backend seleccionado"
  default = "us-east-1"
}

variable "nombre_bucket" {
  type = string
  description = "Nombre del Bucket"
  default = "ch-diego-orellano-tp1-20260730"
}

variable "dynamodb_table" {
  type = string
  description = "Nombre de la tabla de dynamodb para los locks"
 default = "terraform-locks"
}

variable "environment" {
  type = string
  description = "entorno de desarrollo"
  default = "dev"
}