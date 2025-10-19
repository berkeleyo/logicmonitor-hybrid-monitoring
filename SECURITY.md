# Security 🔒

- No credentials or identifiers are stored in this repo. All scripts use placeholders.
- Use dedicated, read‑only IAM/GCP roles for monitoring.
- Limit network access to Collectors/Agents (IP allow‑lists, TLS).
- Rotate any API tokens per policy; never commit keys.
- Implement RBAC in LogicMonitor; separate admin from read‑only viewers.
