resource "random_id" "s3_suffix" {
  byte_length = 6
}

resource "aws_s3_bucket" "s3-static" {
  bucket = "terraform-project-1-${random_id.s3_suffix.dec}"


}
resource "aws_s3_bucket_public_access_block" "disable-pub-acess" {
  bucket                  = aws_s3_bucket.s3-static.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "s3-policy-pubRead" {
  bucket = aws_s3_bucket.s3-static.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "PublicReadGetObj"
      Effect    = "Allow"
      Principal = "*"
      Action    = "s3:GetObject"
      Resource  = "${aws_s3_bucket.s3-static.arn}/*"


    }]

  })


}
resource "aws_s3_bucket_website_configuration" "static-website" {
  bucket = aws_s3_bucket.s3-static.id
  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"

  }
}

resource "aws_s3_object" "index_html" {
  bucket       = aws_s3_bucket.s3-static.id
  key          = "index.html"
  source       = "../build/index.html"
  etag         = filemd5("../build/index.html")
  content_type = "text/html"

}

resource "aws_s3_object" "error_html" {
  bucket       = aws_s3_bucket.s3-static.id
  key          = "error.html"
  source       = "../build/error.html"
  etag         = filemd5("../build/error.html")
  content_type = "text/html"

}