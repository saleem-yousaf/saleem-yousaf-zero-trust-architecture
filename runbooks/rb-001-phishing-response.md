# RB-001 Phishing Response Runbook

## Trigger

- User reports suspicious email.
- SIEM detects malicious URL, attachment or sender.
- Email security platform raises high-confidence phishing alert.

## Triage Steps

1. Confirm sender, recipient, subject and delivery scope.
2. Extract URLs, domains, IPs, hashes and attachments.
3. Enrich IOCs using threat intelligence.
4. Search SIEM for matching activity across users, endpoints and DNS logs.
5. Confirm whether any user clicked, downloaded or authenticated.

## XSOAR Actions

- Detonate attachments.
- Check URL/domain reputation.
- Block malicious domains in ZIA.
- Block malicious IOCs on Palo Alto/FortiGate where appropriate.
- Create incident ticket.
- Notify affected users.

## Containment

- Remove email from mailboxes.
- Reset credentials if compromise suspected.
- Revoke active sessions.
- Isolate endpoint if malware executed.

## Closure

- Document scope and impact.
- Update detections.
- Add confirmed IOCs to blocklists.
- Capture lessons learned.
