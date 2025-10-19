# Architecture

- **Hyper‑V**: Use the LM Windows agent or WMI. Place a Collector with network reachability to hosts/VMs.
- **AWS**: Enable LM’s AWS integration via a **cross‑account IAM role** with read‑only permissions. Metrics via CloudWatch + API.
- **GCP**: Enable LM’s GCP integration using a **service account** scoped to a **custom read‑only role**. Metrics via Cloud Monitoring API.

> See README for Mermaid diagrams. Network egress from Collectors to LogicMonitor SaaS must be allowed.
