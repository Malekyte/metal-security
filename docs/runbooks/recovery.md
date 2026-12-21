# Security recovery runbook

## Recovery status

The initial repository baseline is not a complete disaster
recovery implementation. Application-state backup coverage
and restoration procedures require verification.

## Recovery order

1. Restore host networking, storage and Docker prerequisites.
2. Restore protected credentials and required persistent state.
3. Restore AdGuard configuration and verify DNS resolution.
4. Restore certificate lineage and NPM application state.
5. Restore Authentik PostgreSQL and persistent application files.
6. Restore Security-owned systemd units and automation.
7. Reconcile firewall policy with the approved reference.
8. Validate dependent Agency, Database and Reporting services.

Preserve an independent administrative access path throughout
recovery. Avoid making DNS, proxy and identity changes
simultaneously without a tested rollback path.

## Required validation

- DNS resolution and configured rewrites.
- DNS filtering and intended client restrictions.
- Reverse proxy routing and TLS certificate validity.
- Effective access-list and firewall enforcement.
- Authentik login, MFA and OAuth authorization.
- DDNS execution and certificate renewal integration.
- Dependent service connectivity.
- Negative authorization and external exposure tests.

## Rollback

Use the previously approved release and protected state backups.
Application database restoration must follow service-specific
compatibility requirements.

Do not overwrite production application state using the partial
configuration references stored in this repository.

## Outstanding work

- Verify backup coverage and consistency.
- Establish off-host backup protection.
- Test application-state restoration.
- Define recovery time and recovery point objectives.
- Validate certificate deployment and renewal.

## Security-sensitive permission restoration

After restoring or recreating Nginx Proxy Manager:

1. Validate the storage root ownership and mode.
2. Validate SQLite database ownership and mode.
3. Confirm ordinary host users cannot access protected storage.
4. Confirm the container retains required storage access.
5. Validate Nginx configuration and application availability.

After restoring the tunnel service:

1. Validate the allocated UID/GID against the identity registry.
2. Restore only explicitly identified service ownership.
3. Verify systemd credential delivery and storage isolation.
4. Validate health, readiness and authenticated MCP connectivity.

Consult `configs/filesystem/permissions.tsv` for required values.

Do not recursively change application storage ownership.
