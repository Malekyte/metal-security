# Security remediation register

## SEC-07A: Tunnel identity collision

Status: Remediated; operational validation passed.

The previous host UID 999 overlapped with PostgreSQL and
the Paperless broker runtime identities.

The tunnel now uses UID/GID 20001:20001.

Systemd InaccessiblePaths denies access to:

- /srv/appdata
- /srv/backups
- /var/lib/docker

Validation established:

- Dedicated process identity.
- PostgreSQL host DAC access denied.
- Redis directory write access denied.
- Observed Redis data file access denied.
- Effective service mount namespace isolation.
- Credential integrity preserved.
- Tunnel health and readiness.
- Authenticated MCP database health.

Rollback reference:
`/var/backups/metallurgy/tunnel/20261221T022817Z-identity-migration`

The Agency domain owns the service implementation.

## SEC-07B: NPM persistent storage exposure

Status: Remediated; operational validation passed.

The NPM persistent storage root was changed from mode 0755
to 0700. Its SQLite database was changed from 0644 to 0600.

Ownership remains root:root.

Validation established:

- Ordinary host access denied for tested accounts.
- Required container storage access preserved.
- Nginx configuration valid.
- Certificate deployment hook syntax valid.
- Container remained running without restart.
- Gateway and Authentik HTTP availability.
- Authenticated MCP database health.

Rollback reference:
`/var/backups/metallurgy/security/20261221T023048Z-npm-permissions`

## Outstanding security work

- Effective Docker and UFW network isolation.
- Broader host and container identity assessment.
- Redis directory metadata exposure.
- Security backup coverage and restoration testing.
- OAuth refresh, revocation and MFA acceptance.
- Certificate deployment acceptance.
- Container image digest pinning.
- Reboot and container recreation persistence.
- Automated permission and configuration drift detection.
- Review of potential historical NPM database exposure.

No exploitation has been established by these findings.
