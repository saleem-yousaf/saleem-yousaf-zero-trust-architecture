# Secure Landing Zone Reference Implementation

This package contains sanitized reference artefacts for a multi-cloud Zero Trust secure landing zone using AWS, Azure, Palo Alto, FortiGate, Zscaler SSE, SIEM and XSOAR.

## Contents

- `iac/aws-terraform` - Terraform reference modules for AWS networking, guardrails and log forwarding.
- `iac/azure-bicep` - Azure Bicep templates for hub/spoke networking, NSGs, Application Gateway, API Management and policy assignments.
- `configs/paloalto` - Palo Alto NGFW and Panorama reference configuration snippets.
- `configs/fortigate` - FortiGate, FortiManager/FortiAnalyzer-oriented configuration snippets.
- `configs/zscaler` - ZIA/ZPA policy templates and app segment examples.
- `configs/siem-xsoar` - SIEM log onboarding and XSOAR playbook examples.
- `runbooks` - Operational runbooks for SOC, firewall, VPN, Zscaler and cloud response scenarios.
- `docs` - Rule matrices and architecture assumptions.

## Disclaimer

All examples are illustrative and sanitized. Replace CIDRs, hostnames, IPs, tenant IDs, service names, API keys and secrets before use. This is not production-ready code without environment-specific design review, vendor validation and security testing.
