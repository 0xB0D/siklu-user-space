#!/bin/bash
systemctl stop systemd-resolved
sleep 2
hostapd ceragon-6ghz-hostapd.conf &
sleep 5
ip addr add 192.168.1.1/24 dev br0
sleep 1
ip link set br0 up
sleep 5
dnsmasq --conf-file=dnsmasq-6ghz.conf &

# Now the 6ghz interface
hostapd ceragon-6ghz-hostapd-0.conf &
sleep 5
ip addr add 192.168.192.1/24 dev br1
sleep 1
ip link set br1 up
sleep 5
dnsmasq --conf-file=dnsmasq-6ghz-0.conf &

# Now the 6ghz interface

