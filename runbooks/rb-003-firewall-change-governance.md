# RB-003 Firewall Change Governance Runbook

## Purpose

Ensure Palo Alto and FortiGate firewall changes follow Zero Trust, least privilege and audit requirements.

## Required Inputs

- Business justification.
- Source identity or subnet.
- Destination workload or app.
- Ports, protocols and application IDs.
- Data classification.
- Expiry date for temporary access.
- Security profile requirements.

## Review Checklist

- No any-any access.
- No direct internet access to management or database services.
- Rule uses explicit source and destination.
- Rule uses application-default where possible.
- Logging enabled.
- Threat profile applied.
- NAT requirement documented.
- SIEM forwarding validated.

## Implementation

1. Create change request.
2. Peer review rule.
3. Deploy through Panorama or FortiManager.
4. Validate traffic path.
5. Monitor logs for 24 hours.
6. Update documentation and rule owner.
