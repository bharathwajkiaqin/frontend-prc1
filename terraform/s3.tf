provider "aws" {
  region = "ap-southeast-2"
}
resource "aws_s3_bucket" "b" {
  bucket = "my-bucket-bharath-17-12"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_bucket_public_access_block" "public_policy" {
  bucket = aws_s3_bucket.b.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "s3_bucket_policy" {
  bucket = aws_s3_bucket.b.id
  policy = jsonencode ({
    Version = "2012-10-17"
    Statement = [ 
      {    
        Effect = "Allow"
        Principal = "*"
        Action = "s3:GetObject"
        Resource = "${aws_s3_bucket.b.arn}/*"
      }
    ]
  })
}        
