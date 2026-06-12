# Service Onboarding Runbook

## Purpose

This runbook explains how to onboard a new service using the reusable Kubernetes platform template.

## Inputs Required

| Input | Example |
|---|---|
| Service name | catalog-api |
| Environment | dev, stage, prod |
| Container image | ghcr.io/example/catalog-api:1.0.0 |
| Application port | 8080 |
| Public hostname | catalog.dev.example.com |
| Metrics path | /metrics |
| Secret store reference | platform-secret-store |

## Onboarding Steps

### 1. Generate the service folder

```bash
./scripts/render-service.sh catalog-api dev catalog.dev.example.com
```

### 2. Review generated manifests

```bash
ls examples/catalog-api
```

### 3. Render Kubernetes YAML

```bash
kubectl kustomize examples/catalog-api/overlays/dev
```

### 4. Open a pull request

The pull request should explain:

- Service being onboarded
- Environment
- Hostname
- Required secrets
- Monitoring endpoint

### 5. Wait for CI validation

GitHub Actions checks whether YAML and Kustomize rendering are valid.

### 6. Merge after review

After approval, merge into the main branch.

### 7. Argo CD sync

Argo CD detects the Git change and applies the manifests to the cluster.

### 8. Validate service health

```bash
kubectl get ns
kubectl get pods -n catalog-api-dev
kubectl get ingress -n catalog-api-dev
kubectl get servicemonitor -n catalog-api-dev
```

## Rollback

Rollback is performed by reverting the Git commit and allowing Argo CD to sync the previous known-good state.
