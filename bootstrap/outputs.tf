# En este archivo van los valores de salida 

output "s3_bucket_name" {
  value = aws_s3_bucket.tf_state.bucket
  description = "Nombre del bucket s3 que esta configurado como backend remoto"
}

output "dynamodb_table_name" {
  value = aws_dynamodb_table.tf_locks.name
  description = "Nombre de la tabla de DynamoDB que se usa para el State Locking"
}

