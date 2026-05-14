provider "aws" {
  region = "ap-south-1"   # Mumbai region
}

# Create S3 Bucket
resource "aws_s3_bucket" "mywebapp_bucket" {
  bucket = "mywebapp-terraform-bucket-1234573276372382632"   # Change this (must be unique)

  tags = {
    Name        = "MyTerraformBucket"
  }
}
resource "aws_s3_bucket_public_access_block" "example" {
  bucket = aws_s3_bucket.mywebapp_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "mywebapp_bucket_policy" {
  bucket = aws_s3_bucket.mywebapp_bucket.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = "*"
        Action = "s3:GetObject"
        Resource = "${aws_s3_bucket.mywebapp_bucket.arn}/*"
      }
    ]
  })
}

resource "aws_s3_bucket_website_configuration" "mywebapp_website" {
    bucket = aws_s3_bucket.mywebapp_bucket.id
    
    index_document {
        suffix = "index.html"
    }
    
}

resource "aws_s3_object" "index_html" {
  bucket = aws_s3_bucket.mywebapp_bucket.id
  key    = "index.html"
  source = "index.html"
  content_type = "text/html"
}
resource "aws_s3_object" "style_css" {
  bucket = aws_s3_bucket.mywebapp_bucket.id
  key    = "style.css"
  source = "style.css"
  content_type = "text/css"
}

output "name" {
  value = aws_s3_bucket_website_configuration.mywebapp_website.website_endpoint
}