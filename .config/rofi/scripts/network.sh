#!/bin/bash
if [[ -z "$1" ]]; then
    echo "── WiFi Networks ──"
    nmcli -t -f SSID,SIGNAL,SECURITY dev wifi list | sed 's/:/ /g'  # list available wifi networks
    echo "── Saved Connections ──"
    nmcli -t -f NAME connection show                                  # list saved connections
    echo "── WiFi On ──"
    echo "── WiFi Off ──"
    echo "── VPN Status ──"
else
    case "$1" in
        "── WiFi Networks ──"|"── Saved Connections ──")
            ;;
        "── WiFi On ──")
            nmcli radio wifi on ;;
        "── WiFi Off ──")
            nmcli radio wifi off ;;
        "── VPN Status ──")
            nmcli connection show --active ;;
        *)
            nmcli connection up "$1" 2>/dev/null ||                   # try connecting by saved name first
            nmcli dev wifi connect "$1"                               # fallback to connecting by SSID
        ;;
    esac
fi
