# External dependencies

This register identifies prerequisites not supplied by the repository.
Populated credentials and persistent application state must not be
committed to Git.

## ENV files

| Path | Consumer | Owner | Mode |
|---|---|---|---|
| /etc/metallurgy/acme/godaddy.env | ACME automation | root:root | 0600 |
| /etc/metallurgy/ddns.env | DDNS automation | root:root | 0600 |
| /opt/stacks/authentik/.env | Authentik stack | root:root | 0600 |

All three files are required, sensitive and externally provisioned.
Security owns their configuration and credential lifecycle.

## Persistent storage

| Host path | Container destination | Observed UID:GID | Mode |
|---|---|---|---|
| /srv/appdata/adguard/conf | /opt/adguardhome/conf | 0:0 | 0755 |
| /srv/appdata/adguard/work | /opt/adguardhome/work | 0:0 | 0755 |
| /srv/appdata/nginx-proxy-manager/data | /data | 0:0 | 0755 |
| /srv/appdata/nginx-proxy-manager/letsencrypt | /etc/letsencrypt | 0:0 | 0755 |
| /opt/stacks/authentik/data | /data | 1000:1000 | 0775 |
| /opt/stacks/authentik/certs | /certs | 1000:1000 | 0775 |
| /opt/stacks/authentik/custom-templates | /templates | 0:0 | 0755 |

All listed mounts are read-write in the observed deployment.

Authentik PostgreSQL uses the Docker-managed named volume
authentik_database, mounted at /var/lib/postgresql/data.
Its observed storage ownership is 70:70 with mode 0700.

The Docker-managed volume must be provisioned through Docker,
not by manually creating its internal storage path.

## Certificate dependencies

- Host Certbot installation and certbot.timer.
- GoDaddy DNS API access.
- Wildcard certificate for *.metal.sentinull.dev.
- Host certificate lineage under /etc/letsencrypt.
- NPM certificate storage and deployment integration.
- Legacy ingress certificate deployment integration.

Private keys, ACME account state and certificate stores are
excluded from Git.

## Networks

| Network | Security consumers |
|---|---|
| adguard_default | AdGuard |
| backend | NPM, Authentik server |
| authentik_default | Authentik server, worker, PostgreSQL |

Infrastructure provisions the shared backend network.
Compose manages stack-specific networks.

## Host prerequisites

- Docker Engine and Docker Compose.
- systemd.
- UFW.
- Certbot.
- Bash and utilities required by the captured automation.
- Working DNS, HTTPS and external DNS provider connectivity.
- Persistent storage availability.

Exact package versions and complete automation dependency
validation remain outstanding.

## External services

- GoDaddy DNS.
- ACME certificate authority.
- Configured upstream DNS resolvers.
- OAuth clients consuming Authentik identity services.

## Recovery dependencies

Complete application recovery requires protected backups of
AdGuard configuration, NPM state, Authentik database and
persistent files, certificate material and external credentials.

Repository references alone are insufficient for recovery.

## Managed filesystem permissions

`configs/filesystem/permissions.tsv` records required ownership
and permission settings for security-sensitive persistent paths.

The Nginx Proxy Manager storage root must be root-owned with
mode 0700. Its SQLite database must have mode 0600.

The tunnel service requires its allocated UID/GID 20001 and
the corresponding state and configuration directory ownership.

Tunnel implementation artifacts belong to the Agency domain.
Security owns the identity allocation and isolation requirements.

The permission registry is declarative and is not an automatic
deployment or remediation mechanism.
