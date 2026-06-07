output "static_website_content" { //fetches the url instead of visiting the console again
  value = aws_s3_bucket_website_configuration.static-website.website_endpoint
  
}