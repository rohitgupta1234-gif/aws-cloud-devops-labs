# VPC, Subnets, Route Tables & Security Groups

## 1. Public vs. Private Subnets

| Feature | Public Subnet | Private Subnet |
| :--- | :--- | :--- |
| **Route to IGW (`0.0.0.0/0`)** | Yes | No |
| **Auto-assign Public IPv4** | Optional (typically enabled for web/bastion hosts) | Disabled |
| **Typical Workloads** | Load Balancers, Bastion hosts, NAT Gateways | Application servers, RDS databases, internal services |

## 2. Route Tables

Every subnet in a VPC must be associated with a route table.
- **Local Route:** `10.0.0.0/16 -> local` (automatically added; enables intra-VPC communication).
- **Public Route:** `0.0.0.0/0 -> igw-xxxxxxxx` (sends non-local internet traffic to the Internet Gateway).

## 3. Security Groups vs. Network ACLs (NACLs)

- **Security Groups (Instance-level, Stateful):**
  - Evaluate **Allow** rules only (everything else is implicitly denied).
  - **Stateful:** If inbound traffic is allowed (e.g., TCP port 80), return outbound traffic is automatically allowed.
  - Best practice: Restrict SSH (port 22) to your own IP (`/32`), never `0.0.0.0/0` in real environments.
- **Network ACLs (Subnet-level, Stateless):**
  - Evaluate both **Allow** and **Deny** rules in numbered order.
  - **Stateless:** Return traffic must be explicitly allowed in outbound/inbound rules (ephemeral ports `1024-65535`).
