# DNS-Sync

DNS-Sync is an Infrastructure as Code (IaC) project built with Terraform and AWS that demonstrates how to manage DNS records using Amazon Route53 and route traffic through an Application Load Balancer (ALB) to an Ubuntu EC2 web server.

The project is designed as a learning-focused implementation of DNS management and traffic routing in AWS while following infrastructure best practices.

## Features

* AWS Route53 DNS management
* Alias A Records
* WWW subdomain support
* TXT DNS records for domain verification
* Ubuntu EC2 web server deployment
* Application Load Balancer (ALB)
* Target Groups and Listener configuration
* Security Groups
* Custom VPC with public subnets
* Infrastructure managed entirely with Terraform

## Architecture Overview

Traffic flows through the following components:

Domain → Route53 → Application Load Balancer → Target Group → Ubuntu EC2

This approach provides a more scalable and resilient setup compared to directly pointing DNS records to an EC2 public IP address.

## Project Structure

```text
dns-sync/
│
├── provider.tf
├── variables.tf
├── network.tf
├── security.tf
├── ec2.tf
├── alb.tf
├── route53.tf
├── outputs.tf
├── terraform.tfvars
├── README.md
├── ARCHITECTURE.md
└── .gitignore
```

## Technologies Used

* Terraform
* AWS Route53
* AWS EC2
* AWS Application Load Balancer
* AWS VPC
* Ubuntu Linux

## Prerequisites

Before deploying the project, ensure you have:

* AWS Account
* Terraform installed
* AWS CLI configured
* Registered domain name
* Existing Route53 Hosted Zone
* Appropriate IAM permissions

Verify Terraform installation:

```bash
terraform version
```

Verify AWS authentication:

```bash
aws sts get-caller-identity
```

## Deployment

### Initialize Terraform

```bash
terraform init
```

### Validate Configuration

```bash
terraform validate
```

### Review Execution Plan

```bash
terraform plan
```

### Deploy Infrastructure

```bash
terraform apply
```

## Verification

After deployment:

1. Confirm the EC2 instance is running.
2. Confirm the ALB is healthy.
3. Verify Route53 records exist.
4. Open your domain in a browser.
5. Verify the DNS resolves to the ALB endpoint.

Example checks:

```bash
dig yourdomain.com
```

```bash
dig www.yourdomain.com
```

```bash
dig TXT yourdomain.com
```

## Learning Outcomes

This project helps you understand:

* DNS fundamentals
* Route53 Hosted Zones
* Alias DNS records
* Application Load Balancers
* Target Groups
* AWS networking basics
* Infrastructure as Code with Terraform

## Future Enhancements

Potential future improvements include:

* HTTPS with ACM Certificates
* Route53 Health Checks
* DNS Failover Routing
* Multi-EC2 Load Balancing
* Auto Scaling Groups
* CloudWatch Monitoring
* Route53 Weighted Routing
* Route53 Latency Routing

## Cleanup

To remove all provisioned infrastructure:

```bash
terraform destroy
```

## Cost Awareness

This project is intended for learning purposes.

AWS Route53 Hosted Zones and Application Load Balancers are not covered by all Free Tier offerings and may incur charges.

Always destroy unused infrastructure to avoid unexpected costs:

```bash
terraform destroy
```
