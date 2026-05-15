# RB-002 VPN Abuse Runbook

## Trigger

- Excessive failed VPN logins.
- Login from unusual geography.
- Impossible travel.
- Login from high-risk IP or anonymizer.

## Triage Steps

1. Identify username, source IP, VPN zone and device posture.
2. Review MFA outcome and certificate validation.
3. Correlate with identity provider events.
4. Check successful login after failures.
5. Validate business context with user or manager.

## Containment

- Terminate VPN session.
- Temporarily disable account if compromise suspected.
- Block source IP on firewall or SSE platform.
- Force password reset and MFA re-registration if needed.

## Recovery

- Restore access after identity assurance.
- Review VPN policy and conditional access rule.
- Update XSOAR playbook thresholds if needed.
