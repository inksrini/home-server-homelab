# Monitoring and Maintenance

## Uptime Kuma

Uptime Kuma can monitor availability of selected services using HTTP(S), TCP, Ping and other supported monitor types. It reports availability; it is not a complete host performance or SMART monitoring system.

Suggested monitors:
- OMV web UI (LAN or tailnet-only).
- Jellyfin HTTP endpoint.
- Uptime Kuma itself (external monitor where practical).
- Router/switch ping.
- Tailscale peer reachability where meaningful.

Do not expose the monitoring dashboard publicly.

## Maintenance cadence

### Weekly
- Review service availability and unexpected restarts.
- Check disk space.
- Check backup job result.

### Monthly
- Review SMART attributes and drive temperature.
- Apply updates through the supported OMV/Debian and container workflows.
- Review Tailscale device list and access.
- Test a small restore.

### Before major changes
- Export OMV and router/switch configuration where supported.
- Back up Docker Compose files and persistent application data.
- Record current versions and rollback steps.

## Evidence

Keep sanitized screenshots and notes showing:
- Container status.
- Uptime/availability history.
- Disk health (hide serial numbers).
- Backup success and restore result.
- Software versions and maintenance date.
