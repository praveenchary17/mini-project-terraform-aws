output "s3_website_endpoint" {
  description = "The S3 static website endpoint URL"
  value       = aws_s3_bucket.static_site.website_endpoint
}

output "cloudfront_domain_name" {
  description = "The CloudFront distribution domain name"
  value       = aws_cloudfront_distribution.static_site.domain_name
}
