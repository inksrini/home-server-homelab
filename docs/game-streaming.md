# Remote Game Streaming — Sunshine + Moonlight

## Roles

- **Sunshine:** streaming host on the Ryzen 5 9600X Windows PC.
- **Moonlight:** streaming client on the mobile phone.
- **Tailscale:** private connectivity between the phone and workstation when away from home.

The workstation renders the game. Moonlight receives the encoded stream and sends input back. The H61 NAS is not the game-rendering machine.

## Host prerequisites

- Windows PC connected by wired Ethernet where possible.
- A GPU/encoder supported by the selected Sunshine build.
- A game that runs acceptably on the host.
- Sleep/power settings configured intentionally.
- Stable host address or tailnet name.
- Windows firewall rules limited to the required private network access.

The currently identified Ryzen 5 9600X system has integrated Radeon graphics and no discrete GPU has been identified. Verify available encoder support and actual game performance before expecting high-resolution or demanding game streaming. Sunshine only streams what the host can render and encode.

## Client prerequisites

- Moonlight installed on the phone.
- Stable Wi-Fi or mobile data.
- Bluetooth controller or suitable touch controls, if needed.
- Tailscale connected when outside the LAN.

## Pairing and testing

1. Install Sunshine from its official project release/documentation.
2. Configure a strong host administration password and allowed applications.
3. Install Moonlight on the phone.
4. Pair on the trusted home LAN first.
5. Confirm video, audio, input and controller behaviour.
6. Add Tailscale and test over mobile data.
7. Start with a conservative resolution/bitrate and increase only when stable.

Do not expose Sunshine's administration interface or streaming ports directly to the public Internet.

## Performance factors

- Host GPU rendering performance and hardware encoder.
- Host wired Ethernet speed.
- Home Internet upload bandwidth.
- Client download bandwidth and Wi-Fi quality.
- Round-trip latency and packet loss.
- Phone decoder support, thermal behaviour and battery.

## Validation

- [ ] Sunshine runs on the Ryzen host.
- [ ] Moonlight pairs over LAN.
- [ ] Controller input works.
- [ ] Tailscale path works from an external network.
- [ ] Measured resolution, bitrate, FPS and latency are recorded.
- [ ] Performance is tested in an actual game, not inferred from a successful desktop connection.
