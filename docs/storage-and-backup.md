# Storage and Backup Strategy

## Before touching disks

The photo shows three SATA HDDs, but the image does not reliably establish their capacities, condition, or whether they contain data. Inventory them first using labels and \`smartctl\`.

Never assume:
- A disk is empty because it was collected second-hand.
- A SMART "PASSED" result guarantees health.
- RAID protects against deletion, malware, theft or controller failure.
- Three different disk capacities can be combined without capacity loss or complexity.

## Suggested role separation

| Storage | Suggested role |
|---|---|
| Dedicated SSD (recommended if available) | OMV operating system |
| Data disk(s) | Media and general shares |
| Separate physical disk | Backup target |
| External disk/off-site copy | Optional second backup |

If only three HDDs are available, do not sacrifice the only copy of data to create a pool. First determine which disk is suitable as data and which can serve as an independent backup. A future additional disk may be needed for stronger backup coverage.

## SMART inventory commands

On a Debian-based host with smartmontools installed:

\`\`\`bash
sudo smartctl --scan
sudo smartctl -a /dev/sdX
\`\`\`

Replace \`/dev/sdX\` only after identifying the correct device. Do not copy/paste a guessed device name into destructive commands.

Useful attributes include reallocated sectors, pending sectors, offline uncorrectable sectors, temperature, power-on hours and error logs. Interpret values for the specific drive model.

## Backup principles

Use a 3-2-1 mindset where practical:
- At least 3 copies of important data.
- On 2 different types of media.
- At least 1 copy off-site.

For a modest personal lab, start with:
1. Primary files on the server.
2. Scheduled copy to a physically separate backup disk.
3. Important documents and irreplaceable content copied to an encrypted off-site/cloud or rotated external backup.

Use versioned/snapshot-capable backups where possible so accidental deletion is recoverable. Test restore regularly.

## Example rsync copy

Example only; verify source and destination mounts before using:

\`\`\`bash
rsync -aHAX --numeric-ids --info=progress2 /srv/source/ /srv/backup/server-source/
\`\`\`

A simple mirror can propagate deletions. For important data, use versioned backups or a tool with retention rather than relying only on \`--delete\`.

## Acceptance tests

- [ ] Disk identity and capacity recorded.
- [ ] SMART report saved privately.
- [ ] Filesystem mounted through OMV.
- [ ] SMB permissions tested as intended user.
- [ ] Backup destination is physically separate.
- [ ] Restore test completed and documented.
