# AWS Cloud & DevOps Labs

A structured, hands-on learning repository documenting my journey into **AWS Cloud**, **Linux**, **Docker**, **GitHub Actions CI/CD**, and **Terraform**.

> **Status & Cost Notice:** This is an active learning repository containing starter exercises, architecture notes, and configuration templates. No live AWS resources are deployed automatically from this repository, and all Terraform/AWS CLI steps are intended for manual execution inside AWS Free Tier limits with strict cleanup after each lab.

---

## Learning Roadmap

- [x] Set up repository structure, architecture diagrams, and cost-control guidelines
- [ ] **Lab 1 — IAM & Security:** Configure IAM users, MFA, billing alarms, and least-privilege policies
- [ ] **Lab 2 — Networking (VPC):** Build a custom VPC with public/private subnets, route tables, and security groups
- [ ] **Lab 3 — Compute (EC2):** Launch a Linux EC2 instance, configure SSH key pairs, and host a sample service
- [ ] **Lab 4 — Storage (S3):** Practice bucket policies, versioning, lifecycle rules, and static website hosting
- [ ] **Lab 5 — Containers (Docker):** Containerize a sample Python/Flask app and run it locally
- [ ] **Lab 6 — CI/CD (GitHub Actions):** Automate linting, validation, and Docker build checks on push
- [ ] **Lab 7 — Infrastructure as Code (Terraform):** Validate and plan a VPC + subnet stack using Terraform

---

## Repository Structure

```text
aws-cloud-devops-labs/
├── README.md
├── .github/
│   └── workflows/
│       └── ci.yml                       # Automated validation & Docker build check (no cloud deploy)
├── aws/
│   └── s3-static-site-lab.md            # S3 bucket & static hosting exercise
├── diagrams/
│   └── vpc-ec2-architecture.md          # Mermaid VPC, subnet, IGW, and EC2 diagram
├── docker/
│   ├── Dockerfile                       # Multi-layer Python container exercise
│   ├── app.py                           # Minimal HTTP health-check demo app
│   └── README.md                        # Local build & run instructions
├── docs/
│   ├── cleanup-and-cost-control.md      # Billing alarms & resource teardown checklist
│   ├── iam-least-privilege.md           # IAM concepts & least-privilege policy example
│   ├── troubleshooting.md               # Common AWS, Docker, and Terraform issues
│   └── vpc-subnets-routing-security.md  # Subnets, route tables, IGW, and security groups
└── terraform/
    ├── main.tf                          # Starter VPC & subnet configuration (untested)
    ├── outputs.tf
    ├── variables.tf
    └── README.md                        # Safe local validate/plan instructions
```

---

## Safety & Security Rules

1. **Never commit secrets:** No AWS access keys, secret keys, `.pem` files, or real AWS account IDs.
2. **Use IAM roles/SSO or least-privilege users** instead of the root account.
3. **Always tear down lab resources** after testing — see [Cleanup & Cost Control](docs/cleanup-and-cost-control.md).
