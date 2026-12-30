#!/sbin/sh
set -eu

# Android's recovery-log cleanup preserves last_* files. Keep the raw TWRP log
# before reboot so diagnostics survive even when compressed log.gz is removed.
if [ -d /cache/recovery ] && [ -r /tmp/recovery.log ]; then
    if cp /tmp/recovery.log /cache/recovery/last_twrp_log; then
        chmod 0600 /cache/recovery/last_twrp_log
    else
        echo "Could not preserve TWRP log in /cache/recovery" >&2
    fi
fi

# TWRP calls /sbin/rebootsystem.sh immediately before a system reboot. Clear only the
# 32-byte BCB command field on the verified SH-02J misc partition so a stale
# "boot-recovery" request cannot send the next boot back into recovery.
misc_dev=/dev/block/mmcblk0p48
if [ ! -b "$misc_dev" ]; then
    echo "Cannot clear recovery boot command: $misc_dev is absent" >&2
    exit 1
fi

dd if=/dev/zero of="$misc_dev" bs=32 count=1
sync
echo "Cleared the recovery boot command from $misc_dev"
