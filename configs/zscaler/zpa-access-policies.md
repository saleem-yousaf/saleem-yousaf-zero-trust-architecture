# ZPA Access Policy Standards

| Policy | Users | Device Posture | Destination | Action |
|---|---|---|---|---|
| Finance App | Finance group | Managed, encrypted, EDR healthy | finance-erp-prod | Allow |
| Supplier Support | Named supplier users | Managed or isolated browser | supplier-support-portal | Allow time-bound |
| Admin Bastion | Privileged admins | Managed, certificate, EDR healthy | admin-bastion-access | Allow with MFA/PAM |
| Default Private App Access | Any | Any | Any private app | Deny |

## Requirements

- Application access only; no broad network access.
- Access must be identity, group and posture based.
- Third-party access must be time-bound.
- All access logs forward to SIEM.
- High-risk sessions trigger XSOAR review.
