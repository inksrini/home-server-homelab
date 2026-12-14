# Network Architecture

## Objectives

- Keep the H61 server reachable on the home LAN and private overlay.
- Keep the Ryzen workstation wired for low-latency game streaming.
- Use the D-Link managed switch as the wired distribution point, subject to exact model capability.
- Keep the existing Jio gateway as the Internet edge unless there is a deliberate, tested reason to change it.
- Avoid double NAT and accidental DHCP conflicts.

## Logical topology

\`\`\`mermaid
flowchart LR
    ISP[ISP] --> JIO[Jio router / gateway]
    JIO --> DLINK[D-Link managed switch]
    DLINK --> H61[H61 server]
    DLINK --> RYZEN[Ryzen PC]
    DLINK --> ROOM[TP-Link 5-port switch]
    ROOM --> C5[Archer C5 running OpenWrt]
    ROOM --> OTHER[Other wired devices]
    PHONE[Mobile on Wi-Fi or mobile data] -. Tailscale .-> H61
    PHONE -. Tailscale .-> RYZEN
\`\`\`

## Addressing and DHCP

1. Identify the Jio router's LAN subnet and DHCP range before making changes.
2. Create DHCP reservations for H61 and Ryzen devices on the gateway, or assign static addresses outside the DHCP pool.
3. Ensure only the intended router provides DHCP on each L2 segment.
4. Document the actual address plan locally; do not publish private addressing if it is unnecessary.
5. Do not configure overlapping LAN subnets on the Jio router and Archer C5.

## Archer C5 role

The Archer C5 may operate as an access point/bridge or as a separate routed segment. Choose one role intentionally. If it is an AP/bridge, normally disable its DHCP server and connect LAN-to-LAN, after confirming the OpenWrt configuration. If it is a router, document the subnet, routing and firewall rules and understand that this may create double NAT.

## Managed switch

The exact model must be confirmed. Do not assume VLAN, LACP, PoE, or 1 GbE capabilities based only on port count or product family. First back up its configuration and record firmware. Begin with a flat LAN. Add VLANs only after management access and recovery are understood.

Potential future VLANs:
- Management: router, switch and server administration.
- Servers: H61 services.
- Trusted clients: personal computers and phones.
- IoT/guest: untrusted or guest devices.

Do not implement VLANs until all participating devices and router paths are known.

## Remote access boundary

Tailscale creates a private overlay between enrolled devices. It does not require exposing the administration services to the public Internet. Prefer Tailscale access to services; restrict access with device identity and host firewalls. Do not use router port forwarding for SMB, OMV, Docker, Jellyfin administration, Sunshine or remote desktop.

## Wake-on-LAN

Wake-on-LAN generally works within a local broadcast domain. First verify it from a wired LAN client while the Ryzen PC is in a supported sleep/shutdown state. A remote phone cannot normally send a layer-2 broadcast directly across the Internet. A trusted always-on H61 host can be used as a relay by running a Wake-on-LAN utility locally after the phone reaches it over Tailscale. This is a later enhancement, not a prerequisite.

## Required validation

- [ ] Record current router and switch configuration backups.
- [ ] Verify one DHCP server per subnet.
- [ ] Verify H61 and Ryzen have stable addresses.
- [ ] Verify local file transfer and latency on wired Ethernet.
- [ ] Verify Tailscale peer connectivity over mobile data.
- [ ] Verify no prohibited services are exposed through router port forwarding.
