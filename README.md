# AWS S3 Static Website with CloudFront using Terraform

This project provisions an S3 bucket for static website hosting and a CloudFront distribution as a CDN using Terraform.

## Prerequisites
- [Terraform](https://www.terraform.io/downloads.html)
- AWS account and credentials configured

## Usage
1. Clone this repository and navigate to the project directory.
2. Edit `terraform.tfvars` and set a globally unique S3 bucket name.
3. Place your website files (e.g., `index.html`, `error.html`) in the `website-files/` directory.
4. Initialize and apply Terraform:
   ```sh
   terraform init
   terraform apply
   ```
5. Upload your website files to the S3 bucket (see below).

## Uploading Website Files
After provisioning, upload your static files to the S3 bucket:
```sh
aws s3 sync website-files/ s3://<your-bucket-name>/
```

## Outputs
- **S3 Website Endpoint**: Direct S3 website URL
- **CloudFront Domain Name**: CDN URL for your static site

## Cleanup
To destroy all resources:
```sh
terraform destroy
```
