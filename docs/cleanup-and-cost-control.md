# Cleanup & Cost-Control Guide

Cloud labs can incur unexpected charges if resources are left running. Follow this checklist before and after every AWS exercise.

## Before Starting Labs

1. **Enable Billing Alerts:** In AWS Billing & Cost Management, enable billing alerts and create an **AWS Budget** (e.g., Zero-Spend Budget or \$1/month threshold) with email notifications.
2. **Check Free Tier Eligibility:** Verify instance types (`t2.micro` / `t3.micro` depending on region) and storage limits before launching.
3. **Avoid Paid Networking Extras:** Do not leave **NAT Gateways** or **unattached Elastic IPs** running—both charge hourly.

## End-of-Lab Teardown Checklist

- [ ] **EC2:** Terminate (do not just stop) unused lab instances; delete unused EBS volumes and snapshots.
- [ ] **Elastic IPs:** Release any unattached Elastic IP addresses.
- [ ] **NAT Gateways / Load Balancers:** Delete immediately after networking labs.
- [ ] **S3:** Empty and delete temporary test buckets.
- [ ] **Terraform:** Run `terraform destroy` inside the lab directory and confirm `0` remaining resources in the AWS Console.
- [ ] **Billing Check:** Verify AWS Cost Explorer / Billing Dashboard 24 hours after a lab to confirm \$0 unexpected spend.
