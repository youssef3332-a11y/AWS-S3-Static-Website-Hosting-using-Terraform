terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  required_version = ">= 1.3.0"
}

provider "aws" {
  region  = "us-east-1"   # The region where your S3 bucket will be created
  profile = "youssef-dev" # The AWS CLI profile we just configured
}

# 1. Create the S3 Bucket
resource "aws_s3_bucket" "website_bucket" {
  bucket = "youssef-static-website-12345" # must be globally unique

  website {
    index_document = "index.html"
    error_document = "error.html"
  }
}
resource "aws_s3_bucket_public_access_block" "website_public_access" {
  bucket = aws_s3_bucket.website_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# 2. Public Access Policy for the Bucket
resource "aws_s3_bucket_policy" "website_bucket_policy" {
  bucket = aws_s3_bucket.website_bucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = ["${aws_s3_bucket.website_bucket.arn}/*", aws_s3_bucket.website_bucket.arn]
      }
    ]
  })
}

# 3. Upload static website files
resource "aws_s3_object" "website_files" {
  for_each = fileset("${path.module}/../static-files", "**")

  bucket = aws_s3_bucket.website_bucket.id
  key    = each.value
  source = "${path.module}/../static-files/${each.value}"

  # Set correct content type for each file
  content_type = lookup({
    "html" = "text/html",
    "css"  = "text/css",
    "js"   = "application/javascript",
    "png"  = "image/png",
    "jpg"  = "image/jpeg",
    "jpeg" = "image/jpeg",
    "gif"  = "image/gif",
    "svg"  = "image/svg+xml",
    "ico"  = "image/x-icon"
  }, split(".", each.value)[length(split(".", each.value)) - 1], "binary/octet-stream")

  # Generate etag to detect file changes
  etag = filemd5("${path.module}/../static-files/${each.value}")
}

# 4. Output the Website Endpoint
output "website_url" {
  value = aws_s3_bucket.website_bucket.website_endpoint
}
