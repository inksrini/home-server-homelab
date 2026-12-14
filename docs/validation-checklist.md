# Validation Checklist and Test Log

Record a date, method, expected result, actual result, and pass/fail for each test. A checked box without evidence is not sufficient for a portfolio claim.

## Hardware and network
- [ ] Exact model and revision of each networking device recorded.
- [ ] H61 CPU, RAM, NIC, SATA ports and PSU identified.
- [ ] All disks identified by model/capacity.
- [ ] Switch uplinks and negotiated link speeds verified.
- [ ] DHCP reservations and routing documented.
- [ ] No unintended double NAT or competing DHCP services.

## NAS
- [ ] OMV install and version recorded.
- [ ] Web UI reachable only from authorized network.
- [ ] Filesystem mounts survive reboot.
- [ ] SMB read/write tested as an ordinary user.
- [ ] Unauthorized user cannot access restricted share.

## Containers
- [ ] Compose project starts.
- [ ] Persistent config remains after container recreation.
- [ ] Container restart policy behaves as expected.
- [ ] No credentials committed into Git.

## Jellyfin
- [ ] Library scan completed.
- [ ] LAN playback tested.
- [ ] Playback mode recorded.
- [ ] Mobile playback over Tailscale tested.

## Remote control and gaming
- [ ] Tailscale connectivity tested over mobile data.
- [ ] RustDesk remote session tested.
- [ ] Sunshine/Moonlight pairing tested.
- [ ] Controller and audio tested.
- [ ] Actual game performance recorded.

## Backups and recovery
- [ ] Scheduled backup completed.
- [ ] Backup target physically separate from primary data.
- [ ] Restore completed from backup.
- [ ] Recovery notes written.

## Test log template

| Date | Component | Test | Expected | Actual | Result | Evidence |
|---|---|---|---|---|---|---|
| YYYY-MM-DD | Example: SMB | Read/write from Windows | File create/read/delete works | Pending | Not tested | — |
