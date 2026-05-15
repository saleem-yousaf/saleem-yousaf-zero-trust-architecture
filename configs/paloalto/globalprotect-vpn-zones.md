# Palo Alto GlobalProtect VPN Zone Model

| Zone | User Population | Controls | Access |
|---|---|---|---|
| vpn-corp | Standard employees | MFA, managed device, User-ID | Published internal apps only |
| vpn-admin | Privileged admins | MFA, certificate, PAM | Bastion and management services |
| vpn-partner | Business partners | Federated IdP, MFA | Approved partner APIs/apps |
| vpn-supplier | Vendors | MFA, time-bound access | Named support endpoints only |
| vpn-breakglass | Emergency administrators | Approval, full logging | Critical recovery systems |

## Standards

- No VPN zone has unrestricted access to data zones.
- VPN-to-VPN traffic is denied.
- Split tunnelling is disabled for privileged access.
- All sessions are logged to SIEM.
- High-risk events trigger XSOAR investigation workflows.
