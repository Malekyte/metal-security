# Changelog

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
