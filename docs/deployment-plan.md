# Deployment Plan

This document defines a conservative build order. Complete and test each phase before moving on.

## Phase 0 — Hardware inventory and data protection

- Photograph model labels on the H61 motherboard, CPU, RAM, switch, Cisco device and disks.
- Identify exact CPU SKU, RAM size, SATA port count, NIC chipset, power supply and cooling.
- Record every disk's model, serial (keep serials private), capacity and current contents.
- Inspect SMART health and run non-destructive tests first.
- Do not format, partition, wipe, pool or RAID disks until you know whether they contain data.
- Decide which separate disk is the OS disk and which physical disk will hold backups.

**Exit criteria:** Hardware inventory is complete; important existing data is backed up; no disk is unidentified.

## Phase 1 — Install the NAS operating system

- Check the current OpenMediaVault installation guide and supported Debian base for the exact OMV release.
- Install OMV on a dedicated OS disk, not on the only copy of media/data.
- Connect server using Ethernet.
- Set a stable address using the router's DHCP reservation or a documented static address.
- Update through OMV-supported procedures.
- Record OMV version, kernel, IP plan (privately) and hardware inventory.

**Exit criteria:** OMV web interface is reachable from a trusted LAN client and survives a reboot.

## Phase 2 — Storage and SMB

- Confirm disks by model and capacity.
- Review SMART attributes and extended self-tests.
- Create filesystem(s) only on disks approved for erasure.
- Mount filesystems through OMV.
- Create shared folders and least-privilege users/groups.
- Enable SMB and test read/write access from Windows.
- Create a separate backup destination; do not treat RAID as backup.

**Exit criteria:** Share access works from a second device; permissions are verified; backup target is independent.

## Phase 3 — Container platform

- Follow the OMV-Extras guide for the Compose plugin version compatible with the installed OMV release.
- Store container configuration and application data on a deliberate persistent path.
- Avoid installing application dependencies directly into OMV's base system.
- Create one Compose project per service.
- Keep secrets in local \`.env\` files excluded from Git.

**Exit criteria:** A test container starts, survives restart, and its persistent data remains after recreation.

## Phase 4 — Media server

- Deploy Jellyfin using the Compose example in \`../config/jellyfin/compose.yaml\`.
- Mount media directories read-only into Jellyfin initially.
- Complete library scan and metadata matching.
- Test Direct Play over LAN before remote playback.
- Test mobile playback over Tailscale.
- Only investigate transcoding after checking CPU/GPU codec support and measured resource usage.

**Exit criteria:** A test file plays on a phone and the observed playback mode is recorded.

## Phase 5 — Remote network

- Install Tailscale on server, Ryzen PC and phone using official guides.
- Authenticate devices with the intended account and enable MFA on the identity provider.
- Confirm device names and access controls.
- Test access to approved services over mobile data.
- Do not advertise routes or enable exit nodes unless required and understood.

**Exit criteria:** Phone can reach the H61 service and Ryzen PC privately from outside the home.

## Phase 6 — Workstation services

- Install Sunshine on the Windows host and configure applications and input.
- Install Moonlight on the phone and pair it over the private network.
- Install RustDesk and test a separate remote desktop session.
- Keep host firewall rules narrow; do not open arbitrary inbound ports to the Internet.
- Test on home Wi-Fi and mobile data separately.

**Exit criteria:** Game stream and remote desktop each work from a remote network with recorded quality/latency.

## Phase 7 — Monitoring and power-on

- Deploy Uptime Kuma and create monitors for the server and critical services.
- Add Wake-on-LAN only after confirming local BIOS/NIC support.
- Test local wake from sleep before testing wake via an H61 relay.
- Document which power states are supported. Full shutdown may not work on every board/NIC.

**Exit criteria:** Monitoring alerts on a controlled test failure; Wake-on-LAN has a recorded result.

## Phase 8 — Backup and restore

- Schedule backup jobs to a separate physical destination.
- Define what is backed up: documents, Compose files, service data, and selected configuration exports.
- Keep media re-downloadable or separately protected based on its value.
- Perform an actual restore to a temporary directory or spare disk.
- Record restore time and any errors.

**Exit criteria:** A test restore succeeds. A backup that has never been restored is unproven.
