# Personal Media Server — Jellyfin

## Objective

Host a personal media library on the H61 server and stream it to authorized clients on the LAN and, through private connectivity, while away.

## Why Jellyfin

Jellyfin provides a self-hosted media server with a web interface and clients for supported devices. It is the media catalogue/playback service; it does not improve the server's CPU/GPU capabilities.

## Directory layout

Example layout, adjusted to actual OMV shared-folder paths:

\`\`\`text
Media/
├── Movies/
│   ├── Movie Name (Year)/
│   │   └── Movie Name (Year).mkv
│   └── Another Movie (Year)/
└── TV Shows/
    └── Series Name/
        └── Season 01/
\`\`\`

Use clear filenames and consistent folder naming to improve metadata matching.

## Compose deployment

The example in \`../config/jellyfin/compose.yaml\` is a template. Before deploying:
- Replace the media and config paths with the actual OMV shared-folder paths.
- Confirm user/group IDs if using bind mounts.
- Do not expose the web port on the public Internet.
- Back up the configuration directory.
- Keep media bind mounts read-only unless Jellyfin needs write access for a deliberate reason.

## Direct Play versus transcoding

- **Direct Play:** the client supports the file's container, video codec, audio codec and subtitles; the server sends it with little processing.
- **Remux:** the server changes container/stream packaging without full video re-encode in many cases.
- **Transcoding:** the server converts media because the client cannot play the source format or bitrate. This can be CPU/GPU intensive.

Start with Direct Play. Measure actual CPU utilization and network throughput. Do not promise 4K transcoding until hardware and codec acceleration are verified.

## Remote playback

Prefer Tailscale to reach Jellyfin privately. The phone must be enrolled in the same tailnet and authorized. Do not port-forward Jellyfin to the public Internet for convenience.

## Legal and privacy note

Use media you own or are authorized to access and stream. Keep the server private and authorize only intended users.

## Validation

- [ ] Jellyfin container starts and persists after restart.
- [ ] Movie library is scanned.
- [ ] Playback on LAN works.
- [ ] Playback mode (Direct Play / Remux / Transcode) is identified.
- [ ] Playback over Tailscale works on mobile data.
- [ ] No public router port-forward is configured.
