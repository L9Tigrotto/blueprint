#import "/shared/template.typ": todo

= Configuration and Runbook

// Purpose: runtime environments, operational configuration, secrets, networking,
// deployment execution, smoke checks, and rollback.
// Note: ISO/IEC/IEEE 12207 configuration management governs baselines and
// configuration items (01-release-strategy), distinct from runtime env config below.

== Environments
// dev, staging, production (or local/self-hosted), and what differs between them.
#todo[Describe the environments and how they differ (config, data, scale).]

== Runtime Configuration and Secrets
// Non-secret config mechanism (env vars, config files) and secrets storage
// (vault, secret manager, local keyring). Never commit secrets or credentials.
#todo[Describe runtime configuration and secret handling across environments.]

== Networking and TLS
// Domains, reverse proxies, TLS certificates, CORS/firewall rules (mark N/A if not networked).
#todo[Describe domains, TLS, and network boundary rules (or mark N/A).]

== Deployment Runbook and Smoke Checks
// Step-by-step deploy/upgrade commands, database/state migrations, and post-deploy checks.
#todo[Write the deployment/upgrade runbook and post-deploy smoke checks.]

== Rollback Procedure
// How to revert a failed release (including data/schema rollback or forward-fix strategy).
#todo[Define the rollback procedure and recovery checks.]
