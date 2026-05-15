# Architecture Assumptions

## Security Model

- Deny by default between all trust zones.
- No broad `any-any` access rules.
- All inter-zone traffic must be explicitly authorized.
- All firewall allow and deny events are logged.
- Internet ingress is restricted to approved public services only.
- Management services are never directly exposed to the internet.
- Remote access is identity-aware and posture-aware.
- Third-party access is app-specific, time-bound and monitored.

## Reference Zones

| Zone | Description |
|---|---|
| internet | Public internet |
| perimeter | DMZ, WAF, API ingress and public-facing services |
| app | Application workloads |
| data | Database and storage services |
| management | Bastion, PAM, monitoring and admin tooling |
| vpn-corp | Corporate VPN users |
| vpn-admin | Privileged administrators |
| vpn-partner | Partner users |
| vpn-supplier | Vendor support users |
| soc | SIEM, SOAR, log collectors and security tooling |
| cloud-aws | AWS VPC workloads |
| cloud-azure | Azure VNet workloads |
| zscaler | ZIA/ZPA/SSE access path |

## Example CIDRs

| Network | CIDR |
|---|---|
| AWS Hub VPC | 10.10.0.0/16 |
| AWS App VPC | 10.20.0.0/16 |
| Azure Hub VNet | 10.40.0.0/16 |
| Azure App VNet | 10.50.0.0/16 |
| On-Premise | 10.80.0.0/16 |
| VPN Corporate Pool | 10.90.10.0/24 |
| VPN Admin Pool | 10.90.20.0/24 |
| VPN Partner Pool | 10.90.30.0/24 |
| VPN Supplier Pool | 10.90.40.0/24 |
