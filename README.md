# AWS S3 Static Website Hosting with Terraform

This project demonstrates how to host a static website on AWS S3 using Infrastructure as Code (Terraform).

## 🏗️ Architecture

- **S3 Bucket**: Configured for static website hosting
- **Bucket Policy**: Public read access for website files
- **Static Files**: HTML, CSS, and assets managed by Terraform

## 📋 Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform >= 1.3.0 installed
- AWS account with S3 permissions

## 🚀 Deployment

1. **Clone the repository:**
   ```bash
   git clone <your-repo-url>
   cd AWS-S3-Static-Website-Hosting-using-Terraform
   ```

2. **Navigate to Terraform directory:**
   ```bash
   cd s3-static-website
   ```

3. **Initialize Terraform:**
   ```bash
   terraform init
   ```

4. **Review the plan:**
   ```bash
   terraform plan
   ```

5. **Deploy the infrastructure:**
   ```bash
   terraform apply
   ```

6. **Get the website URL:**
   ```bash
   terraform output website_url
   ```

## 🗂️ Project Structure

```
├── README.md
├── .gitignore
├── s3-static-website/
│   ├── main.tf           # Main Terraform configuration
│   └── terraform.tfstate # State file (local - not committed)
└── static-files/
    ├── index.html        # Homepage
    ├── about.html        # About page
    ├── contact.html      # Contact page
    ├── styles.css        # Stylesheet
    ├── error.html        # 404 error page
    └── blog/
        ├── index.html    # Blog homepage
        └── *.html        # Blog posts
```

## 🔧 Configuration

### Bucket Name
Update the bucket name in `s3-static-website/main.tf`:
```terraform
resource "aws_s3_bucket" "website_bucket" {
  bucket = "your-unique-bucket-name-here"
}
```

### AWS Profile
Update the AWS profile in `s3-static-website/main.tf`:
```terraform
provider "aws" {
  region  = "us-east-1"
  profile = "your-aws-profile"
}
```

## 🧹 Cleanup

To destroy all resources:
```bash
cd s3-static-website
terraform destroy
```

## 📚 Learning Resources

- [Terraform S3 Website Configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_website_configuration)
- [AWS S3 Static Website Hosting](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html)

## 🤝 Contributing

This is a learning project. Feel free to fork and experiment!

## ⚠️ Cost Notice

This project uses AWS resources that may incur charges. S3 website hosting is typically very low cost, but please monitor your AWS billing.