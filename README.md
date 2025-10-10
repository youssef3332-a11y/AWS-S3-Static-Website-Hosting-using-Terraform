# AWS S3 Static Website Hosting with Terraform

![Architecture Diagram](assets/architecture.png)

A complete static website hosting solution using AWS S3, Terraform automation, and custom domain setup.

**Live Website**: [https://aitoug.xyz](https://aitoug.xyz)(not any more)

## 🏗️ Architecture

### Terraform-Managed Resources:
- **S3 Bucket**: Static website hosting with automated file uploads
- **Bucket Policy**: Public read access for web content
- **Public Access Block**: Configured for website hosting

### Manual Configuration (AWS Console):
- **Custom Domain**: `aitoug.xyz` registration and DNS
- **Route 53**: Domain routing and DNS management
- **CloudFront CDN**: Global content delivery and caching
- **SSL Certificate**: HTTPS encryption via AWS Certificate Manager

## 🚀 Quick Start

```bash
# Clone and setup
git clone https://github.com/youssef3332-a11y/AWS-S3-Static-Website-Hosting-using-Terraform.git
cd AWS-S3-Static-Website-Hosting-using-Terraform/s3-static-website

# Deploy
terraform init
terraform plan
terraform apply

# Get website URL
terraform output website_url
```

## � Project Structure

```
├── s3-static-website/
│   └── main.tf              # Terraform configuration
├── static-files/
│   ├── index.html           # Homepage
│   ├── about.html, contact.html, error.html
│   ├── styles.css           # Stylesheet
│   └── blog/                # Blog section
└── assets/
    └── architecture.png     # Architecture diagram
```

## 🛠️ Key Features

- **Infrastructure as Code**: Terraform for reproducible deployments
- **Automated File Management**: Files uploaded and versioned automatically
- **Custom Domain + HTTPS**: Professional URL with SSL encryption
- **Global CDN**: CloudFront for worldwide performance
- **Cost Optimized**: Uses AWS Free Tier efficiently (~$0.50/month)

## 🧹 Cleanup

```bash
terraform destroy  # Removes S3 resources
# Manual cleanup: Route 53, CloudFront, SSL certificate
```

## 📚 Learning Outcomes

- Terraform fundamentals and AWS integration
- S3 static website hosting and routing
- Domain management with Route 53 and CloudFront
- Security best practices and cost optimization

---

**Built with AWS, Terraform, and modern web technologies**