# Port and Connectivity Matrix

| Flow | Source | Destination | Port/Protocol | Inspection Point | Notes |
|---|---|---|---|---|---|
| Remote user to private app | ZPA user | App segment | TCP 443 | Zscaler ZPA | App-only access |
| Corp VPN to app | vpn-corp | app-zone | TCP 443 | Palo Alto | User-ID and MFA required |
| Admin VPN to bastion | vpn-admin | mgmt-zone | TCP 22/3389/443 | Palo Alto | PAM and certificate required |
| App to database | app-zone | data-zone | TCP 5432 | Palo Alto/FortiGate | Explicit app-to-db only |
| Firewall logs to SIEM | firewalls | SIEM collectors | TCP 6514 | Internal logging path | Syslog TLS |
| AWS API ingress | internet/perimeter | API Gateway | TCP 443 | WAF/NGFW | Public API entry |
| Azure API ingress | internet/perimeter | API Management | TCP 443 | App Gateway/WAF/NGFW | Public API entry |
| App to cloud service | app-zone | PrivateLink/Private Endpoint | TCP 443 | Cloud route controls | No public internet |
| Cloud audit logs | AWS/Azure | SIEM | API/TCP 443 | Log pipeline | Normalized in SIEM |
