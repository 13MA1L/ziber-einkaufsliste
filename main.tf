provider "aws" {
  region = "us-east-1"
}

# Dein bestehender Bucket
resource "aws_s3_bucket" "website" {
  bucket = "ziber-bucket"
}

# index.html hochladen / aktualisieren
resource "aws_s3_object" "index" {
  bucket = aws_s3_bucket.website.bucket
  key    = "index.html"
  source = "index.html"

  content_type = "text/html"
}