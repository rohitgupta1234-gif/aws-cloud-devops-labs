# Lab: Amazon S3 Storage & Static Website Exercise

## Objective
Practice creating an S3 bucket, uploading files via the AWS CLI, enabling versioning, and cleaning up the bucket safely.

> **Prerequisite:** Configure AWS CLI locally (`aws configure`) with a least-privilege IAM user—never commit keys to Git.

## Steps

1. **Create a globally unique bucket:**
   ```bash
   aws s3 mb s3://your-unique-lab-bucket-name --region ap-south-1
   ```

2. **Enable bucket versioning:**
   ```bash
   aws s3api put-bucket-versioning \
     --bucket your-unique-lab-bucket-name \
     --versioning-configuration Status=Enabled
   ```

3. **Upload a sample file & list contents:**
   ```bash
   echo "<h1>Hello from S3 Lab</h1>" > index.html
   aws s3 cp index.html s3://your-unique-lab-bucket-name/
   aws s3 ls s3://your-unique-lab-bucket-name/
   ```

4. **Clean up (required to avoid storage charges):**
   ```bash
   aws s3 rm s3://your-unique-lab-bucket-name --recursive
   aws s3 rb s3://your-unique-lab-bucket-name --force
   ```
