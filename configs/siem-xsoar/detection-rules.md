# SIEM Detection Rule Examples

## VPN Brute Force

Condition:
- More than 10 failed VPN authentications from one source in 10 minutes.
- Followed by one successful login.

Response:
- Trigger XSOAR VPN brute force playbook.
- Enrich source IP.
- Check impossible travel.
- Require account review.

## Suspicious East-West Traffic

Condition:
- Workload in app zone attempts connection to unauthorized data zone service.
- Denied by firewall but repeated more than 20 times in 15 minutes.

Response:
- Create SOC case.
- Enrich source asset.
- Check vulnerability and endpoint telemetry.

## Cloud Privilege Escalation

Condition:
- IAM policy change or role assumption from unusual principal or location.

Response:
- Trigger cloud compromise playbook.
- Capture recent CloudTrail or Azure Activity events.
- Disable credentials when approved.
