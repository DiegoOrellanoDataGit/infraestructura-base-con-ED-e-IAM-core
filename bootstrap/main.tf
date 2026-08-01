# 1. Primero debo configurar el proveedor de AWS
#aws_region esta declarada en el archivo variables de boostrap
provider "aws" {
  region = var.aws_region
  
}

# 2. Segundo debo declarar los recursos que voy a utilizar en S3
#las variabes utilizadas tambien se encuentran en el archivo variables de la carpeta bootstrap
resource "aws_s3_bucket" "tf_state" {
  bucket = "${var.nombre_bucket}-${var.environment}-tf-backend"
force_destroy = true #marcandose en true puedo borrar el bucket aunque tenga datos en el entorno de pruebas

tags = {
    Name = "Terraform State Storage"
    Environment = var.environment
    ManagedBy = "Terraform-Bootstrap"
}
}


#En esta parte manejamos el versionado del bucket, asi guardamos el historial de cambios y podemos recuperar datos ante un posible ataque
resource "aws_s3_bucket_versioning" "tf_state_versioning" {
  bucket = aws_s3_bucket.tf_state.id 
  versioning_configuration {
    status = "Enabled"
    }
  }
# Aca vamos a manejar el cifrado

resource "aws_s3_bucket_server_side_encryption_configuration" "tf_state_crypto" {
    bucket = aws_s3_bucket.tf_state.id

    rule{
        apply_server_side_encryption_by_default {
          
          sse_algorithm = "AES256"
        }
    }
}

resource "aws_dynamodb_table" "tf_locks" {
  name = "terraform-locks-${var.environment}"
  billing_mode = "PAY_PER_REQUEST" # pago por demanda
  hash_key = "LockID" #parametro para terraform

attribute {
  name = "LockID"
  type = "S"
}

tags = {
   Name = "Terraform State Lock Table"
   Enviroment = var.environment
   ManagedBy = "Terraform-Bootstrap"
}

}
