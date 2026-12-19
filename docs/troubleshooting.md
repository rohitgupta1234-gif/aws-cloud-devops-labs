# Troubleshooting Guide

## 1. EC2 SSH Connection Timed Out
- **Cause:** Security Group does not allow TCP port `22` from your current IP, or the instance is in a private subnet without a public IP / IGW route.
- **Fix:** Check the EC2 Security Group inbound rules, confirm your public IP hasn't changed, and verify the subnet's Route Table has `0.0.0.0/0 -> igw-...`.

## 2. EC2 SSH `Permissions are too open` Error
- **Cause:** Private key (`.pem`) has overly permissive file permissions.
- **Fix (Linux/macOS):** `chmod 400 your-key.pem`

## 3. S3 `AccessDenied` on Static Website or `aws s3 cp`
- **Cause:** Missing IAM permissions, **Block Public Access** enabled when testing public static hosting, or missing bucket policy.
- **Fix:** Verify `aws sts get-caller-identity`, check IAM policy actions (`s3:GetObject`, `s3:PutObject`), and review S3 Block Public Access settings.

## 4. Docker `Cannot connect to the Docker daemon`
- **Cause:** Docker Desktop (Windows/macOS) or `docker` service (Linux) is not running.
- **Fix:** Start Docker Desktop, or on Linux run `sudo systemctl start docker`.

## 5. Terraform `No valid credential sources found`
- **Cause:** Running `terraform plan` without AWS credentials configured.
- **Fix:** For syntax/structure checks without AWS credentials, use `terraform fmt -check` and `terraform validate` (after `terraform init -backend=false`).
