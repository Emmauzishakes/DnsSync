# DNS-Sync Architecture

## Solution Overview

DNS-Sync demonstrates how DNS infrastructure can be managed using Terraform while routing internet traffic through AWS Route53 and an Application Load Balancer to a web server hosted on EC2.

The architecture follows a common production pattern where DNS records point to a load balancer instead of directly targeting a server.

---

## High-Level Architecture

```text
                    Internet
                        │
                        ▼
                  Domain Name
                        │
                        ▼
              Route53 Hosted Zone
                        │
                        ▼
                 Alias A Record
                        │
                        ▼
          Application Load Balancer
                        │
                        ▼
                  Target Group
                        │
                        ▼
                Ubuntu EC2 Server
                        │
                        ▼
                    Nginx Web App
```

---

## Network Architecture

```text
AWS Region
│
└── VPC (10.0.0.0/16)
    │
    ├── Public Subnet A (10.0.1.0/24)
    │     │
    │     ├── Ubuntu EC2
    │     └── ALB Interface
    │
    ├── Public Subnet B (10.0.2.0/24)
    │     │
    │     └── ALB Interface
    │
    ├── Internet Gateway
    │
    └── Public Route Table
          │
          └── 0.0.0.0/0 → Internet Gateway
```

---

## DNS Flow

### Root Domain

```text
example.com
     │
     ▼
Route53 Alias Record
     │
     ▼
Application Load Balancer
```

### WWW Subdomain

```text
www.example.com
        │
        ▼
Route53 Alias Record
        │
        ▼
Application Load Balancer
```

### TXT Verification Record

```text
example.com
     │
     ▼
TXT Record
     │
     ▼
terraform-managed-domain
```

---

## Security Architecture

### ALB Security Group

Allowed:

* HTTP (80) from the internet

Outbound:

* All traffic

### EC2 Security Group

Allowed:

* HTTP (80) from the VPC
* SSH (22) from administrator IP

Outbound:

* All traffic

---

## Components

### Route53

Responsibilities:

* Domain resolution
* Alias DNS records
* TXT verification records
* DNS health-aware routing

### Application Load Balancer

Responsibilities:

* Receive incoming traffic
* Perform health checks
* Forward requests to healthy targets

### Target Group

Responsibilities:

* Register EC2 instances
* Monitor target health
* Route requests to healthy instances

### Ubuntu EC2

Responsibilities:

* Host web application
* Serve content through Nginx

### VPC

Responsibilities:

* Network isolation
* Subnet management
* Routing configuration

---

## Traffic Flow

### User Request Journey

1. User enters domain name in browser.
2. Route53 resolves the domain.
3. Alias record points to the ALB.
4. ALB receives the request.
5. Target Group identifies healthy targets.
6. Request is forwarded to the EC2 instance.
7. Nginx serves the response.
8. Response returns to the user.

---

## Terraform Resource Relationships

```text
VPC
├── Internet Gateway
├── Public Route Table
├── Public Subnet A
├── Public Subnet B
├── EC2 Security Group
└── ALB Security Group

EC2 Instance
└── Target Group Attachment

Application Load Balancer
├── Listener
└── Target Group

Route53
├── Alias Root Record
├── Alias WWW Record
└── TXT Verification Record
```

---

## Scalability Path

Current:

```text
ALB
 │
 ▼
EC2
```

Future:

```text
ALB
├── EC2-1
├── EC2-2
├── EC2-3
└── Auto Scaling Group
```

This architecture provides a strong foundation for future enhancements such as HTTPS, Auto Scaling, failover routing, health checks, and multi-instance deployments.
