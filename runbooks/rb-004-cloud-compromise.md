# RB-004 Cloud Compromise Runbook

## Trigger

- AWS GuardDuty critical finding.
- Azure Defender high severity alert.
- Suspicious IAM/Entra privilege activity.
- Unusual API call pattern.

## Triage Steps

1. Identify cloud account, subscription, region and affected identity.
2. Pull recent CloudTrail or Azure Activity events.
3. Confirm source IP, user agent and authentication context.
4. Identify affected resources and permissions.
5. Check for persistence, new keys, modified roles or new accounts.

## Containment

- Disable suspect access keys or account.
- Revoke sessions.
- Isolate workload via quarantine security group or NSG.
- Block malicious IPs/domains.
- Preserve logs and snapshots.

## Recovery

- Rotate secrets.
- Rebuild affected workloads if required.
- Review IAM and conditional access.
- Update detection rules and guardrails.
