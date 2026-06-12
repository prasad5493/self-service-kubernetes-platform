# Self-Service Kubernetes Platform

A DevOps platform engineering project that standardises Kubernetes service onboarding using reusable templates and GitOps workflows.

This project automates the repetitive setup normally required when a new service joins a Kubernetes platform:

- Namespace creation
- Kubernetes RBAC
- Ingress routing
- External secret references
- Service monitoring with Prometheus
- GitOps delivery with Argo CD
- Environment overlays for dev, stage, and prod

## Problem

Onboarding a new Kubernetes service often requires repeated manual configuration across namespaces, access controls, ingress, secrets, monitoring, and deployment tooling. Manual setup increases lead time, creates inconsistency between services, and makes platform changes harder to audit.

## Solution

This repository provides a reusable service onboarding template. A developer or platform engineer can copy the template, update a small set of service-specific values, and raise a pull request. Once merged, Argo CD can reconcile the desired state into the cluster.

## Outcome

The project demonstrates a repeatable GitOps-based onboarding workflow that reduces manual configuration, improves consistency, and makes service setup reviewable through version control.

## Architecture

```text
Developer Request
      |
      v
Service onboarding values
      |
      v
Reusable Kubernetes templates
      |
      v
GitHub Pull Request + CI validation
      |
      v
GitOps repository
      |
      v
Argo CD syncs Kubernetes resources
      |
      v
Namespace + RBAC + Ingress + Secrets + Monitoring
```

## Repository Structure

```text
.
├── .github/workflows/validate.yml          # CI checks for YAML and Kubernetes manifests
├── docs/
│   └── onboarding-runbook.md               # Step-by-step service onboarding runbook
├── examples/catalog-api/                   # Example onboarded service
├── gitops/applications/                    # Argo CD Application examples
├── scripts/render-service.sh               # Generates a service from the template
└── templates/service-onboarding/           # Reusable Kubernetes onboarding template
```

## What Gets Created for Each Service?

For every service, the template creates:

| Resource | Purpose |
|---|---|
| Namespace | Isolates the service and environment |
| ServiceAccount | Runtime identity for workloads |
| Role and RoleBinding | Least-privilege Kubernetes access |
| Deployment | Example application workload |
| Service | Internal stable networking |
| Ingress | External HTTP routing |
| ExternalSecret | Pulls secrets from a secret manager |
| ServiceMonitor | Enables Prometheus scraping |
| NetworkPolicy | Restricts network traffic |

## Prerequisites

For local validation:

- Git
- Docker Desktop or a Kubernetes cluster, optional
- kubectl, optional
- kustomize, optional
- yq, optional

## Quick Start

Generate a new service from the template:

```bash
./scripts/render-service.sh payment-api dev api.dev.example.com
```

This creates:

```text
examples/payment-api/
```

Validate generated YAML:

```bash
kubectl kustomize examples/payment-api/overlays/dev
```

Apply manually, only for testing:

```bash
kubectl apply -k examples/payment-api/overlays/dev
```

In production, Argo CD would apply this automatically from Git.

## Example GitOps Flow

1. Developer requests a new service namespace.
2. Platform engineer runs the render script or copies the template.
3. Engineer updates service name, hostname, image, ports, and secret references.
4. Pull request is opened.
5. GitHub Actions validates YAML and Kustomize rendering.
6. PR is reviewed and merged.
7. Argo CD detects the Git change and syncs it to Kubernetes.
8. Service is available with RBAC, ingress, secrets, and monitoring already configured.

## Skills Demonstrated

- Kubernetes platform engineering
- GitOps with Argo CD
- Reusable infrastructure templates
- RBAC and least privilege
- Ingress management
- External secrets pattern
- Prometheus monitoring
- CI validation with GitHub Actions
- DevOps documentation and runbooks

## Operational Benefits

- Faster and more consistent service onboarding
- Reduced manual platform engineering effort
- Standardised security controls from day one
- Version-controlled infrastructure changes
- Easier review, rollback, and auditability

## Security Note

This repository contains example configuration only. It does not contain real secrets, credentials, internal domains, or company-specific information.
