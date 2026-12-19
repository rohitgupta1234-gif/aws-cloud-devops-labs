# Terraform Starter Configuration

> **Note:** This starter configuration is **untested against a live AWS account** and is intended for learning `terraform fmt`, `terraform validate`, and `terraform plan`.

## Safe Local Validation (No AWS Credentials Required)

```bash
terraform init -backend=false
terraform fmt -check
terraform validate
```

## Running Against AWS (Manual Only)

Only run `terraform apply` if you have configured AWS CLI credentials and reviewed the [Cleanup & Cost-Control Guide](../docs/cleanup-and-cost-control.md). Always run `terraform destroy` immediately after testing.
