# Firewall, NAT, VPN and SSE Rule Matrix

## Firewall Rules

| Rule ID | Platform | Source Zone | Destination Zone | Source | Destination | Service | Action | Logging |
|---|---|---|---|---|---|---|---|---|
| FW-001 | Palo Alto | vpn-corp | app-zone | VPN-CORP-POOL | APP-SERVERS | HTTPS | Allow | Yes |
| FW-002 | Palo Alto | vpn-admin | mgmt-zone | VPN-ADMIN-POOL | BASTION-HOSTS | SSH/RDP/HTTPS | Allow | Yes |
| FW-003 | Palo Alto | app-zone | data-zone | APP-SERVERS | DB-SERVERS | PostgreSQL 5432 | Allow | Yes |
| FW-004 | FortiGate | app-zone | data-zone | APP-SUBNET-PROD | DB-SUBNET-PROD | PostgreSQL 5432 | Allow | Yes |
| FW-005 | Any | any | any | any | any | any | Deny | Yes |

## NAT Rules

| NAT ID | Platform | Source Zone | Destination Zone | Type | Purpose |
|---|---|---|---|---|---|
| NAT-001 | Palo Alto | app-zone | internet | SNAT | Controlled app egress |
| NAT-002 | Palo Alto | internet | perimeter | DNAT | Public web ingress to WAF |
| NAT-003 | FortiGate | corp-lan | zscaler | SNAT | Forward user web traffic to SSE |
| NAT-004 | Cloud | aws-vpc | azure-vnet | No NAT | Preserve source identity |

## VPN Rules

| VPN ID | Zone | User Type | Destination | Service | Controls |
|---|---|---|---|---|---|
| VPN-001 | vpn-corp | Employees | Internal apps | HTTPS | MFA, managed device |
| VPN-002 | vpn-admin | Privileged admins | Bastion | SSH/RDP/HTTPS | PAM, MFA, certificate |
| VPN-003 | vpn-partner | Partners | Partner API | HTTPS/mTLS | Conditional access |
| VPN-004 | vpn-supplier | Vendors | Support endpoint | SSH/HTTPS | Time-bound access |

## Zscaler Policies

| Policy ID | Component | Users | Destination | Action |
|---|---|---|---|---|
| ZS-001 | ZIA | all | malicious categories | Block |
| ZS-002 | ZIA | corporate users | approved SaaS | Allow with inspection |
| ZS-003 | ZPA | finance users | finance app | Allow app-only |
| ZS-004 | ZPA | suppliers | support portal | Allow time-bound |
| ZS-005 | ZPA | any | network subnet access | Deny |
