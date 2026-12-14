#!/usr/bin/env bash
# Non-destructive Linux hardware inventory. Review output before sharing;
# disk serials, MAC addresses and network configuration can be sensitive.
set -euo pipefail

echo "=== Host ==="
hostnamectl 2>/dev/null || hostname
echo
echo "=== CPU ==="
lscpu 2>/dev/null | grep -E 'Model name|Socket|Core|Thread|CPU\(s\)' || true
echo
echo "=== Memory ==="
free -h 2>/dev/null || true
echo
echo "=== Block devices (model/capacity; serial intentionally omitted) ==="
lsblk -o NAME,TYPE,SIZE,MODEL,TRAN,FSTYPE,MOUNTPOINTS 2>/dev/null || true
echo
echo "=== Network interfaces (MAC intentionally omitted) ==="
ip -brief address 2>/dev/null || true
echo
echo "=== PCI devices ==="
lspci 2>/dev/null | grep -Ei 'ethernet|network|sata|raid|vga|3d' || true

if command -v smartctl >/dev/null 2>&1; then
  echo
  echo "=== SMART device discovery ==="
  sudo smartctl --scan 2>/dev/null || true
else
  echo
  echo "smartmontools not installed; install it using the supported OS package workflow."
fi

echo
echo "Inventory complete. This script does not modify disks or network settings."
