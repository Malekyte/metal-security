# Metallurgy Security

Security services and configuration management for Metallurgy.

## Responsibilities

- DNS resolution and filtering through AdGuard Home.
- Reverse proxy, TLS and access control through Nginx Proxy Manager.
- Identity, authentication and authorization through Authentik.
- Host firewall policy.
- Dynamic DNS and ACME certificate automation.
- Host and container identity governance.

Security is a peer functional domain within Metallurgy.

## Repository structure

| Path | Purpose |
|---|---|
| stacks/ | Security service Compose configurations |
| hosts/metallurgy/ | Host deployment manifest and systemd units |
| scripts/ | DNS and certificate automation |
| configs/ | Selected nondeployable configuration references |
| docs/ | Dependencies, governance and operational runbooks |

The deployment manifest identifies managed production files,
destination paths, ownership and permissions.

Configuration references are descriptive snapshots, not
application imports or complete recovery artifacts.

## Documentation

- [Dependencies](docs/dependencies.md)
- [Recovery runbook](docs/runbooks/recovery.md)
- [Identity governance](docs/identity-governance.md)
- [Repository standard](docs/governance/repository-standard.md)
- [Security policy](SECURITY.md)
- [Release history](CHANGELOG.md)

## Related domains

Infrastructure provides shared host, storage, networking and
observability capabilities. Agency consumes identity and ingress
services. Database and Reporting consume applicable authentication
and reverse proxy services.

Runtime dependencies do not establish organizational hierarchy.
