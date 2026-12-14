# Home Server Homelab

I’ve been collecting old PC and networking parts for a while, and I wanted to put them to some use instead of letting them sit around. The plan is to turn an old H61 desktop into a home server and connect it to my main Ryzen PC and phone.

![The hardware I've collected](assets/hardware-inventory.jpg)

## What I want to build

I want to be able to:

- Keep my files in one place and access them from my devices.
- Store my movie collection and stream it with my own Jellyfin server.
- Connect to my home network when I'm away.
- Control my Windows PC from my phone.
- Play games from my PC on my phone using game streaming.
- Back up important files and keep an eye on whether the services are running.

The idea is to leave the small home server running, while my Ryzen PC only needs to be on when I want to use it.

## Hardware

This is what I've collected so far:

| Part | What I have |
|---|---|
| Server | Old Intel H61 desktop (i3, DDR3) |
| Main PC | Ryzen 5 9600X desktop |
| Main switch | D-Link 28-port managed switch |
| Router | Cisco Small Business device |
| Bedroom switch | TP-Link 5-port unmanaged switch |
| Wi-Fi router | TP-Link Archer C5 AC1200 running OpenWrt |
| Storage | Three SATA hard drives |

I still need to check the exact models, disk capacities and drive health. The photo is just an inventory; it doesn't tell me whether the drives are healthy or what data is on them.

## Software I'm planning to use

| Software | What I'll use it for |
|---|---|
| OpenMediaVault | Manage the server and storage |
| Samba / SMB | Share files on my network |
| Docker Compose | Run services in containers |
| Jellyfin | Stream my own movie library |
| Tailscale | Reach my devices securely from outside |
| RustDesk | Control my Windows PC remotely |
| Sunshine + Moonlight | Stream games from the PC to my phone |
| Uptime Kuma | Check whether services are online |
| rsync | Back up files |

## How I picture it working

The H61 machine will handle storage and services. My Ryzen PC will handle games and desktop applications. My phone will connect to both, either at home or remotely.

```text
                    Internet
                       |
                   Jio Router
                       |
                D-Link Managed Switch
                 /        |         \
                /         |          \
          H61 Server   Ryzen PC    Bedroom Switch
             |            |              |
        Jellyfin       Sunshine       Archer C5
        File Shares    RustDesk
        Backups
        Monitoring

             Phone
               |
            Tailscale
          /     |      \
      Jellyfin RustDesk Moonlight
```

## Build order

1. Get the H61 PC running and install OpenMediaVault.
2. Check the hard drives before using them, then set up file sharing.
3. Run Jellyfin so I can stream my movie library.
4. Set up Tailscale for remote access.
5. Configure RustDesk and Sunshine on the Ryzen PC, then connect with my phone.
6. Add monitoring, backups and Wake-on-LAN.

## Notes

This is a work in progress. Most of the services above are planned, not deployed yet. I'll update the repository as I build and test each part.

I'm also keeping the detailed setup notes in the [docs folder](docs/).

## License

MIT
