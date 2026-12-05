#!/bin/bash
#
# sysreport.sh: Comprehensive list of important details related to the current device.
# Listed items include the hostname, public IP addr, top 3 processes by memory, and
# which ports are listing on the device.
#
# Created by: Tommy Y.
set -euo pipefail

HOSTNAME=$(hostname)
IPADDR=$(curl -s https://checkip.amazonaws.com)

section() {
    echo "================================"
    for item in "$@"; do
        echo "$item"
    done
    echo
}

section "HOSTNAME: $HOSTNAME"
section "PUBLIC IPv4: $IPADDR"
section "TOP 3 PROCESSES:" 
ps aux --sort -pmem | head -4
section "LISTENING PROCESSES:" 
ss -tuln
section "LATEST SYSTEM ERROR:" 
journalctl -p err -n 1 --no-pager
section "TOP 5 SYSTEM PACKAGE INSTALLS BY COUNT:"
grep " installed " /var/log/dpkg.log | awk '{print $5}' | sort | uniq -c | sort -rn | head -5
