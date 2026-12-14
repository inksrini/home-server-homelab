# Remote Access and Security

## Design

Use Tailscale as the private connectivity layer between enrolled devices:
- H61 Linux server.
- Ryzen Windows workstation.
- Android/iOS mobile client.

Then access the relevant service through its private Tailscale IP or MagicDNS name, subject to the host service binding and firewall.

## RustDesk

RustDesk is intended for interactive remote desktop control of the Windows workstation. Configure it only after private connectivity is working. Verify whether the session is direct or uses RustDesk's relay infrastructure; do not assume it is automatically carried over Tailscale.

For a private-only design, follow the RustDesk documentation for direct-IP/ID configuration appropriate to the installed version, and restrict access through host firewall and Tailscale policy.

## Tailscale security checklist

- Enable MFA on the identity provider.
- Enroll only devices you control.
- Remove lost or retired devices from the tailnet.
- Use least-privilege access controls/ACLs or grants where appropriate.
- Protect the account used to administer the tailnet.
- Do not publish auth keys, device keys, QR codes or tailnet screenshots containing sensitive information.
- Do not enable subnet routing or exit-node functionality without a specific need.

## Services that should not be exposed directly

Avoid public port forwarding for:
- SMB/CIFS.
- OMV web administration.
- Docker API or socket.
- Uptime Kuma administration.
- Jellyfin administration (use private access).
- Sunshine administration/streaming.
- RustDesk server components unless you deliberately operate them and understand the security model.

## Remote-control validation

- [ ] Phone can reach H61 over mobile data.
- [ ] Phone can reach Ryzen host over mobile data.
- [ ] RustDesk authentication is protected.
- [ ] Host firewall only allows intended connections.
- [ ] Router has no unnecessary service port forwards.
- [ ] Lost-device removal procedure is understood.
