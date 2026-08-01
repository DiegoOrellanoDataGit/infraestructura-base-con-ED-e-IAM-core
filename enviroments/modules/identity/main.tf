 resource "aws_iam_role" "data_processing_role" {
   name = "role-data-processing-${var.environment}"

   assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
         {
                    Action = "sts:AssumeRole"
                    Effect = "Allow"
                    Principal = {
                    Service = ["lambda.amazonaws.com", "kinesisanalytics.amazonaws.com"]
         }
    }
    ]
   })
   tags = {
    Enviromemt = var.environment
    ManagedBy = "Terraform"
   }
 }

 resource "aws_iam_policy" "strict_s3_policy" {
   name = "policy-s3-restricted-${var.environment}"
   description = "Permisos S3 acotados por prefijo sin comodines globales"

   policy = jsonencode({

        Version = "2012-10-17"
        Statement = [
        {
        Sid = "ListBucketScope"
        Effect = "Allow"
        Action = ["s3:ListBucket"]
        Resource = [var.bucket_arn]
        },
        {
        Sid = "ObjectOperationsScope"
        Effect = "Allow"
        Action = ["s3:GetObject", "s3:PutObject"]
        Resource = ["${var.bucket_arn}/${var.prefix}"]
        }
        ]    
   })
 }

 resource "aws_iam_role_policy_attachment" "attach_data_policy" {
   role = aws_iam_role.data_processing_role.name
   policy_arn = aws_iam_policy.strict_s3_policy.arn
 }