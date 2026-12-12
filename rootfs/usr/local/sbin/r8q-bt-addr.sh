#!/bin/sh
BDADDR_FILE=/etc/bluetooth/r8q-bdaddr
for i in $(seq 30); do
    btmgmt config </dev/null 2>/dev/null | grep -q hci0 && break
    btmgmt info </dev/null 2>/dev/null | grep -q hci0 && break
    sleep 1
done
if btmgmt config </dev/null 2>/dev/null | grep -q missing; then
    if [ -s "$BDADDR_FILE" ]; then
        ADDR=$(cat "$BDADDR_FILE")
    else
        ADDR=$(printf "02:%02x:%02x:%02x:%02x:%02x" $(od -An -N5 -tu1 /dev/urandom))
        mkdir -p /etc/bluetooth
        printf "%s\n" "$ADDR" > "$BDADDR_FILE"
    fi
    btmgmt --index 0 public-addr "$ADDR" </dev/null
fi
sleep 1
btmgmt --index 0 power on </dev/null || true
