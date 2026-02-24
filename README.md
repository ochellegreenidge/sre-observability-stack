# SRE Take-Home – Observability Stack (Terraform + Ansible)

This project provisions and configures a complete observability stack using:

- **Terraform** (AWS infrastructure provisioning)
- **Ansible** (configuration management)
- **Prometheus** (metrics + alerting)
- **Grafana** (dashboards)
- **Grafana Alloy** (pipeline-ready telemetry agent)
- **Node Exporter + Process Exporter** (host-level metrics)

The stack is fully reproducible and idempotent.

---

# Architecture Overview

Terraform provisions:

- EC2 instance (Ubuntu 22.04)
- Security group (SSH + Grafana restricted to my public IP)
- Key pair (referenced by name)

Ansible configures:

- node_exporter (localhost:9100)
- process_exporter (localhost:9256)
- Prometheus (localhost:9090)
  - Scrapes node + process exporters
  - Loads alert rules from `/etc/prometheus/rules.yml`
- Grafana (exposed on :3000)
  - Datasource provisioned
  - Dashboard provisioned
- Alloy (installed and running; pipeline-ready)

All internal services bind to `127.0.0.1` except Grafana, which is externally accessible via the security group restricted to my IP (`/32`).

---

# Quick Start

## 1. Initialize Terraform
make init

## 2. Provision Infrastructure
make apply

## 3. Deploy Configuration
make deploy

## 4. Access Grafana
#Open:
http://<instance_public_ip>:3000

#default login:
admin/admin

## 5. Destroy Infrastructure
make destroy

# Prometheus Alerting
##Alert rules are defined in 
/etc/prometheus/rules.yml

##Example Alerts:
- High CPU usage
- Low available memory

##Validation is performed before restart using:
- promtool check config
- promtool check rules

# Idempotency & Reproducibility
- 'terraform destroy' followed by 'terraform apply' provisions clean infrastructure.
- 'ansible-playbook' can be rerun without issues.
- configuration changes trigger appropiate restarts via handlers.

# Make Targets
##Command     : Description
- make init     : terraform init
- make apply    : provision AWS resources
- make deploy   : run ansible configuration
- make destroy  : tear down infrastructure
- make inventory: show ansible inventory

# Design Notes
- Security group restricts SSH and Grafana to a /32 of my current public IP.
- Prometheus scrapes exporters locally rather than exposing metrics externally.
- Grafana provisioning is file-based (datasource + dashboard).
- Alert rules are managed in Prometheus for deterministic behavior.
- Alloy is installed and running to demonstrate telemetry pipeline capability.

# Improvements
- Remote state backend for terraform
- Use checksums for binary downloads
- Add health-check role with service readiness waits
- Add TLS termination



