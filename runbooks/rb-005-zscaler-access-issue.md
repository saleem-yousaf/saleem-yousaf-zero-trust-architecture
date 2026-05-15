# RB-005 Zscaler ZIA/ZPA Access Issue Runbook

## Trigger

- User cannot access private application through ZPA.
- User internet access blocked by ZIA.
- Conditional access or posture check failure.

## Triage Steps

1. Confirm user identity, group and device state.
2. Validate IdP authentication and MFA status.
3. Check device posture policy.
4. Validate ZPA app segment and server group.
5. Check App Connector health.
6. Review ZIA/ZPA logs and SIEM events.

## Resolution Paths

- Correct group membership.
- Fix posture compliance issue.
- Validate app segment domain and port.
- Restore App Connector service.
- Update policy only where least privilege is maintained.

## Closure

- Document root cause.
- Confirm access is limited to approved app.
- Ensure all events are visible in SIEM.
