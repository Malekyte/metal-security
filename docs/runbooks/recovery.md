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
