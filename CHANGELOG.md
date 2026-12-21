# Changelog

## [0.1.1]

### Security

- Remediated the tunnel host identity collision.
- Allocated dedicated tunnel UID/GID 20001.
- Established explicit tunnel application storage isolation.
- Restricted NPM persistent storage root to mode 0700.
- Restricted NPM SQLite database to mode 0600.
- Verified authenticated gateway connectivity.

### Added

- Host service identity allocation registry.
- Managed filesystem permission requirements.
- Living security remediation register.

### Changed

- Refreshed observed host and container identities.
- Updated identity governance, dependencies and recovery requirements.

### Limitations

- Permission enforcement and drift detection are not automated.
- Tunnel deployment artifacts remain owned by Agency.
- Broader operational security acceptance remains outstanding.

## [0.1.0]

Initial observed production baseline.

### Added

- AdGuard, Authentik and NPM Compose configurations.
- DDNS systemd service and timer.
- DDNS and ACME automation.
- Certificate deployment hooks.
- Ten-artifact deployment manifest.
- Selected DNS, proxy, identity and certificate references.
- Firewall policy reference.
- Observed host and container identity registry.
- Dependency, recovery and security documentation.

### Known limitations

- Application configuration references are partial.
- Application state and credentials are externally managed.
- Identity and filesystem permission remediation is pending.
- Complete recovery and effective security acceptance
  have not been demonstrated.
- Container image digest pinning remains outstanding.
