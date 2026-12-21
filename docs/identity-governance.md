# Host and container identity governance

## Purpose

Prevent unintended filesystem access caused by overlapping
numeric host and container user and group identities.

## Observed identities

See:

- configs/identity/container-identities.tsv
- configs/identity/host-identities.tsv

These files describe observed identities, not approved allocations.

## Known findings

| Identity | Observed overlap | Priority |
|---|---|---|
| UID 999 | metallurgy-tunnel, PostgreSQL, Paperless broker | High |
| UID 1000 | copper, Authentik, Paperless | Medium |
| GID 999 | systemd-journal, PostgreSQL | Review |
| GID 1000 | copper, Authentik, Paperless, Paperless broker | Review |
| UID 65534 | Multiple monitoring containers | Review |

Numeric identity overlap is not proof of effective access.
Mounts, namespaces, ACLs, capabilities and service sandboxing
must also be evaluated.

## Proposed governance standard

- Assign dedicated identities to host service accounts.
- Check proposed identities against existing host accounts,
  container processes and persistent storage ownership.
- Document vendor-required container identities.
- Record and review intentional identity overlaps.
- Validate effective filesystem access.
- Coordinate identity changes with the owning functional domain.
- Never recursively change persistent database ownership
  without a service-specific migration and recovery procedure.

## Remediation sequence

1. Assess and isolate the metallurgy-tunnel service.
2. Allocate a nonconflicting host service identity.
3. Review NPM database and directory permissions.
4. Assess remaining identity overlaps.
5. Establish an approved identity allocation registry.
6. Implement automated deployment validation.

The observed registry will become an approved allocation
registry only after remediation and review.

## Host service identity allocation

The range 20000-20999 is designated for custom Metallurgy
host service identities, subject to collision assessment.

The allocation registry is maintained in
`configs/identity/allocations.tsv`.

Before allocating an identity:

- Check host user and group databases.
- Check active and configured container identities.
- Check persistent storage ownership.
- Assess supplementary group memberships.
- Record the owning functional domain.
- Validate effective service isolation.

The metallurgy-tunnel account is allocated UID/GID 20001.

Container image-defined identities must not be changed solely
to eliminate numeric overlaps. Effective filesystem access
and application compatibility must be evaluated first.

Observed identity inventories are point-in-time references,
not authoritative allocation records.

Host service identity changes must never trigger indiscriminate
recursive ownership changes across application storage.
