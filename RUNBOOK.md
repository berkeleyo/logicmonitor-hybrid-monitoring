# RUNBOOK — LogicMonitor Hybrid Monitoring Cutover 🧭

> **Audience:** Cloud/Infra engineers and on‑call owners  
> **Change type:** Low/medium risk with staged enablement  
> **Scope:** Hyper‑V (on‑prem), AWS EC2, Google Cloud (GCE) — CPU, Memory, Uptime

## 0) Prereqs
- LogicMonitor portal and admin access
- One or more **Collectors/Agents** reachable from monitored environments
- Read‑only cloud access (AWS IAM role, GCP service account) — created outside this repo
- Non‑prod test assets to validate alerts

## 1) Plan
- Confirm device naming and group hierarchy (e.g., `/Prod/Compute/AWS`, `/Prod/Compute/HyperV`).
- Define alert thresholds & escalation chains.
- Schedule a **quiet window** for enabling alert routing.

## 2) Build
- **Hyper‑V**: Install LM Windows agent or enable WMI. See `scripts/install-lm-agent-windows.ps1`.
- **AWS**: Create a cross‑account IAM role for LM and enable the AWS integration.
- **GCP**: Create a read‑only custom role + service account; enable Cloud Monitoring API.

## 3) Test
- Verify metric ingestion: CPU % / Memory % / Uptime.  
- Temporarily tighten thresholds to trigger test alerts (route to test contact).  
- Check dashboards for all three platforms.

## 4) Cutover
- Switch alert routing from **Test** to **Production** escalation chain.  
- Enable standard thresholds.  
- Notify stakeholders: ops, app owners, and incident management.

## 5) Operate
- Weekly noise review; tune datapoints and alerting.  
- Monthly posture check: coverage (all hosts/instances), threshold drift, runbook updates.

## 6) Improve
- Automate onboarding via API (device groups, properties, SDTs).  
- Track SLOs (detection time, MTTA/MTTR) and right‑size alerting.

## Validation checklist
- [ ] CPU, memory, uptime visible for Hyper‑V, EC2, and GCE
- [ ] Alerts route to intended escalation chain(s)
- [ ] Dashboards render without empty widgets
- [ ] Runbook and docs stored with the change ticket reference
