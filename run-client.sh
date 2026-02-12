#!/bin/bash
systemctl stop systemd-resolved
systemctl stop wpa_supplicant.service
killall -9 wpa_supplicant
killall -9 udhcpc
sleep 2

# Enable 4-addr BEFORE connecting
iw dev wlan29g set 4addr on
iw dev wlan32g set 4addr on
 
# First interface
wpa_supplicant -Dnl80211 -iwlan29g -cwpa_supplicant_rockpi5b-29g.conf -B
while ! iw dev wlan29g link | grep -q "Connected"; do sleep 1; done
udhcpc -i wlan29g -f &
#
# # Second interface
wpa_supplicant -Dnl80211 -iwlan32g -cwpa_supplicant_rockpi5b-32g.conf -B
while ! iw dev wlan32g link | grep -q "Connected"; do sleep 1; done
udhcpc -i wlan32g -f &
