# Personal Cloud & Home Entertainment Lab

> A self-hosted home-lab project combining network infrastructure, private storage, personal media streaming, remote desktop access, and game streaming.

![Hardware inventory](assets/hardware-inventory.jpg)

**Status:** Planning and documentation baseline — deployment and validation are tracked explicitly below.  
**Owner:** [inksrini](https://github.com/inksrini)  
**Repository:** [home-server-homelab](https://github.com/inksrini/home-server-homelab)

---

## Project overview

This project repurposes an older Intel H61 desktop as an always-on home server and integrates it with a separate Ryzen 5 9600X Windows PC. The goal is to build a private infrastructure that can:

- Store and share files across devices.
- Stream a personally owned media library through a self-hosted interface.
- Access the home network securely while away.
- Control the Windows workstation remotely.
- Stream games rendered by the workstation to a mobile device.
- Monitor services and maintain recoverable backups.

The H61 server and Ryzen workstation have different roles. The H61 machine is the always-on storage and application host; the Ryzen PC remains the compute and game-rendering host and can be powered down when not in use.

## Goals and scope

| Capability | Planned implementation | Primary host |
|---|---|---|
| NAS and file sharing | OpenMediaVault + SMB | H61 server |
| Containerized applications | Docker Compose managed through OMV | H61 server |
| Personal media library | Jellyfin | H61 server |
| Private remote connectivity | Tailscale | Server, workstation, phone |
| Remote desktop | RustDesk | Ryzen Windows PC |
| Game streaming | Sunshine (host) + Moonlight (client) | Ryzen PC + mobile |
| Service monitoring | Uptime Kuma | H61 server |
| Backup jobs | rsync / scheduled jobs to separate disk | H61 server |
| Remote power-on | Wake-on-LAN, optionally relayed by H61 | H61 → Ryzen PC |

The table describes the target design, not a claim that every service is already deployed.

## Hardware inventory

The following is based on the equipment photo and previously identified equipment. Exact model numbers, capacities, and hardware health must be verified before implementation.

| Component | Current identification | Intended role | Verification needed |
|---|---|---|---|
| Server desktop | Grandiz tower, Intel H61 platform; previously described as an i3/DDR3 system | Always-on server | CPU SKU, RAM capacity, motherboard revision, PSU, SATA ports |
| Managed switch | D-Link 28-port Web Smart switch | Wired network distribution, VLAN/port management if supported | Exact model, hardware revision, firmware, PoE capability |
| Router | Cisco Small Business device | Lab/router function only after identification | Exact model, firmware, reset/configuration state |
| Bedroom switch | TP-Link 5-port unmanaged switch | Extend wired connectivity | Exact model and link speed |
| Wi-Fi router/AP | TP-Link Archer C5 AC1200 with OpenWrt previously installed | Bedroom access point / routed segment as deliberately configured | Hardware revision, OpenWrt build, current LAN/WAN design |
| Storage | Three SATA HDDs visible in photo | Media and file storage | Model, capacity, SMART health, interface, bad-sector status |
| Main workstation | AMD Ryzen 5 9600X Windows PC | Gaming, desktop and Sunshine host | GPU status, Windows edition, Ethernet connection |

**Do not assume disk capacities from photographs.** Do not initialize, format, pool, or RAID any disk until its identity and existing data have been checked.

## Target architecture

```mermaid
flowchart TB
    PHONE[Mobile phone]
    REMOTE[Remote network / Internet]
    JIO[Jio gateway router]
    SWITCH[D-Link managed switch]
    SERVER[H61 home server]
    RYZEN[Ryzen 5 9600X Windows PC]
    BEDSW[TP-Link 5-port switch]
    AP[Archer C5 / OpenWrt]

    PHONE <-->|Tailscale private overlay| REMOTE
    REMOTE <-->|Home Internet connection| JIO
    JIO <-->|LAN uplink| SWITCH

    SWITCH <-->|Ethernet| SERVER
    SWITCH <-->|Ethernet| RYZEN
    SWITCH <-->|Ethernet| BEDSW
    BEDSW <-->|Ethernet| AP

    SERVER --> NAS[OpenMediaVault + SMB]
    SERVER --> MEDIA[Jellyfin]
    SERVER --> MON[Uptime Kuma]
    SERVER --> BACKUP[Backup target]
    RYZEN --> SUN[Sunshine]
    RYZEN --> RUST[RustDesk]
    PHONE --> MOON[Moonlight]
    PHONE --> JELLYAPP[Jellyfin client]
    PHONE --> RUSTAPP[RustDesk client]
    MOON <-->|Game video + input| SUN
    JELLYAPP <-->|Media playback| MEDIA
    RUSTAPP <-->|Remote desktop| RUST
```

See [network architecture](docs/network-architecture.md) for the intended topology, trust boundaries, and design caveats.

## Software stack

| Layer | Selected software | Responsibility |
|---|---|---|
| NAS operating system | OpenMediaVault (OMV) | Web-managed storage and shares |
| Base operating system | Debian, as required by the selected OMV release | Linux host |
| File sharing | SMB/Samba | LAN file access |
| Application deployment | Docker Engine + Compose plugin | Isolated service deployment |
| Media | Jellyfin | Personal media library and streaming |
| Remote network | Tailscale | Private device-to-device connectivity |
| Remote desktop | RustDesk | Windows desktop control |
| Game streaming | Sunshine (host) + Moonlight (client) | Stream games from workstation |
| Monitoring | Uptime Kuma | HTTP/TCP/Ping availability checks |
| Backup | rsync + scheduled jobs | Copies to a separate backup destination |

Use the official project documentation linked from [software references](docs/references.md) and confirm the correct version before installing. Do not install a random Debian version independently of the selected OMV release's supported requirements.

## Planned service layout

```text
home-server-homelab/
├── README.md
├── LICENSE
├── .gitignore
├── assets/
│   └── hardware-inventory.jpg
├── diagrams/
│   └── architecture.mmd
├── docs/
│   ├── deployment-plan.md
│   ├── network-architecture.md
│   ├── storage-and-backup.md
│   ├── media-server.md
│   ├── game-streaming.md
│   ├── remote-access-and-security.md
│   ├── monitoring-and-maintenance.md
│   ├── validation-checklist.md
│   ├── troubleshooting.md
│   └── references.md
├── config/
│   ├── jellyfin/
│   │   └── compose.yaml
│   └── uptime-kuma/
│       └── compose.yaml
└── scripts/
    └── inventory-linux.sh
```

## Deployment phases

1. **Inventory and safety:** identify all hardware, photograph labels, inspect SMART data, and protect existing disk data.
2. **Base server:** install supported OMV release on a dedicated OS disk; use wired Ethernet and assign a DHCP reservation/static address.
3. **Storage and SMB:** mount only verified data disks, create shares/users, and test access from a second device.
4. **Containers:** install the OMV-supported Compose management plugin and deploy one service at a time.
5. **Media:** deploy Jellyfin, add media libraries read-only where possible, and test Direct Play before considering transcoding.
6. **Remote connectivity:** install Tailscale on the server, workstation and mobile; test access over mobile data.
7. **Workstation services:** configure RustDesk and Sunshine on the Ryzen PC; connect Moonlight over the private overlay.
8. **Power-on and monitoring:** test Wake-on-LAN from LAN first, then optionally from the H61 host; deploy Uptime Kuma.
9. **Recovery:** configure backups and complete a restore test before trusting the server with important files.

See the detailed [deployment plan](docs/deployment-plan.md).

## Security principles

- Do not expose SMB, OMV administration, Docker management, Jellyfin administration, RDP, Sunshine, or RustDesk directly to the public Internet.
- Prefer Tailscale for private remote access; do not create router port forwards as a shortcut.
- Use unique passwords, least-privilege users and device-level access controls.
- Keep OMV, Debian, Docker images and host applications updated.
- Keep Docker socket access restricted; it is effectively privileged access to the host.
- Use separate accounts for media access and system administration.
- Do not commit passwords, API keys, Tailscale auth keys, private IP details, router exports, or personal media.
- Protect the router and switch management interfaces on a trusted management network.
- Backups must be independent of the main storage pool; RAID is not a backup.

## Known limitations and design decisions

- The exact H61 CPU, RAM, disk capacities, switch model, Cisco model, and internet upload speed are not yet confirmed.
- The Ryzen 5 9600X currently has integrated Radeon graphics only (no dedicated GPU has been identified). Its iGPU may handle desktop streaming and lightweight workloads, but demanding game performance depends on actual rendering capability. Sunshine does not create GPU performance.
- Jellyfin Direct Play is the first target. Transcoding performance depends on CPU/GPU codec support and must be benchmarked.
- Remote game streaming quality depends on host performance, home upload bandwidth, client download bandwidth, latency, and mobile/Wi-Fi quality.
- Wake-on-LAN requires motherboard/BIOS, NIC, driver and power-state support. Validate locally before designing a remote relay.
- No service is considered operational until the corresponding checks in [validation checklist](docs/validation-checklist.md) have evidence.

## Progress tracking

Use the [validation checklist](docs/validation-checklist.md) as the source of truth. Keep dates, test results, sanitized screenshots and measured values. Update this README only when a capability has actually been deployed and tested.

## License

This repository's documentation, scripts and configuration templates are released under the [MIT License](LICENSE). Third-party products and software remain subject to their own licenses.
