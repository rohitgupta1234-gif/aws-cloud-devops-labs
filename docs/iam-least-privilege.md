# IAM Least-Privilege Principles

**Principle of Least Privilege (PoLP):** Grant an identity (user, group, or role) only the exact permissions required to perform its intended task—nothing more.

## Best Practices

1. **Lock down the Root User:** Enable MFA on the root account and never use it for daily CLI or console work.
2. **Use IAM Roles for Compute:** Attach IAM Roles to EC2 instances or Lambda functions instead of storing long-lived `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY` on disk.
3. **Scope Resources & Actions:** Avoid `"Action": "*"` and `"Resource": "*"` whenever possible.
4. **Use Conditions:** Restrict access by MFA, source IP, or tags where appropriate.

## Example: Read-Only Access to a Specific S3 Bucket

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "ListSpecificBucket",
      "Effect": "Allow",
      "Action": [
        "s3:ListBucket"
      ],
      "Resource": "arn:aws:s3:::example-learning-bucket-placeholder"
    },
    {
      "Sid": "ReadObjectsInSpecificBucket",
      "Effect": "Allow",
      "Action": [
        "s3:GetObject"
      ],
      "Resource": "arn:aws:s3:::example-learning-bucket-placeholder/*"
    }
  ]
}
```
