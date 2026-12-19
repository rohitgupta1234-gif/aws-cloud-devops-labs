# VPC & EC2 Reference Architecture

This diagram illustrates a standard two-tier AWS VPC layout separating internet-facing resources (public subnet) from internal workloads (private subnet).

```mermaid
flowchart TB
    Internet["Internet"] --> IGW["Internet Gateway (IGW)"]
    subgraph VPC["VPC (10.0.0.0/16)"]
        IGW --> PublicRT["Public Route Table (0.0.0.0/0 -> IGW)"]
        subgraph PubSub["Public Subnet (10.0.1.0/24)"]
            PublicRT --> Bastion["EC2 / Web Server (Public IP)"]
            PublicRT --> NAT["NAT Gateway (Optional - Paid)"]
        end
        subgraph PrivSub["Private Subnet (10.0.2.0/24)"]
            PrivRT["Private Route Table (0.0.0.0/0 -> NAT)"] --> App["Internal App / DB Server (No Public IP)"]
        end
        NAT -.-> PrivRT
    end
```

## Key Takeaways

- **Public Subnet:** Has a route `0.0.0.0/0` pointing to the **Internet Gateway (IGW)**. Instances here can receive inbound traffic if their Security Group allows it.
- **Private Subnet:** Has **no direct route** to the IGW. Outbound internet access (e.g., for OS updates) requires a NAT Gateway in the public subnet.
- **Cost Note:** A **NAT Gateway** incurs hourly and data-processing charges even in Free Tier accounts. Skip the NAT Gateway during basic labs unless specifically testing private outbound routing.
