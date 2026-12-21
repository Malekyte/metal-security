# Security policy

## Sensitive information

Never commit populated ENV files, credentials, private keys,
authentication records, password hashes, tokens, application
databases, raw identity exports or runtime logs.

Private repository visibility is not a substitute for secret
management.

Configuration references must use explicit field selection,
manual review and secret scanning before publication.

## Known baseline findings

- Host tunnel service shares UID 999 with PostgreSQL and
  the Paperless broker.
- NPM SQLite database is readable through ordinary host
  filesystem permissions.
- Authentik and Paperless share UID 1000 with copper.
- Additional group and monitoring identity overlaps exist.
- Effective Docker and UFW network isolation is unverified.
- MFA enforcement and application recovery are unverified.

These findings remain open until remediation and acceptance
evidence are recorded.

## Change control

Use the repository governance standard for proposed changes,
validation, release publication and production authorization.

Security-sensitive changes require an explicit rollback plan
and verification of dependent services.

Report suspected credential exposure privately to the
Metallurgy administrator.

## Remediation status

The tunnel identity collision and NPM persistent storage
permission findings have been remediated and operationally
validated.

See `docs/remediation.md` for current finding dispositions,
validation evidence and outstanding security work.

The identity allocation and filesystem permission registries
define required controls. They do not automatically enforce
those controls.

Operational remediation does not constitute full security
accreditation or prove absence of historical exposure.
