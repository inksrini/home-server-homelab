# Troubleshooting Notes

## Cannot open OMV web interface
- Confirm server is powered on and Ethernet link is up.
- Confirm DHCP reservation/static address.
- Confirm the client is on the intended subnet or authorized Tailscale path.
- Check host firewall and OMV web service logs.
- Do not solve this by exposing the interface to the Internet.

## SMB share inaccessible
- Confirm Samba/SMB is enabled in OMV.
- Confirm user and shared-folder permissions.
- Test local IP/name resolution.
- Check Windows saved credentials and SMB client error.
- Do not enable guest access as a blanket workaround.

## Jellyfin playback buffers
- Identify whether the client is Direct Playing, Remuxing or Transcoding.
- Check server CPU/GPU usage and disk throughput.
- Check home upload and client download bandwidth for remote playback.
- Lower bitrate/resolution as a diagnostic.
- Prefer a client-compatible media format to avoid unnecessary transcoding.

## Moonlight cannot connect
- Confirm Sunshine is running and paired on the LAN first.
- Confirm host firewall allows the required private traffic.
- Confirm Tailscale reports both devices online.
- Check route/ACL access and use the tailnet address/name.
- Do not open broad Internet port ranges as a first fix.

## RustDesk session fails
- Confirm both devices can reach one another over the intended private network.
- Confirm RustDesk security/password settings.
- Determine whether the connection uses direct IP or a relay.
- Inspect Windows firewall and RustDesk logs.

## Wake-on-LAN fails
- Test from another wired LAN client first.
- Verify BIOS/UEFI Wake-on-LAN settings.
- Verify NIC driver and Windows power management.
- Confirm the target power state supports wake.
- Test a local magic packet before attempting remote relay.
