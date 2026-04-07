#!/bin/bash

notify() {
    echo "BT: $1" >&2
    command -v notify-send > /dev/null 2>&1 && notify-send "Bluetooth" "$1"
}

bt_powered() {
    bluetoothctl show | grep -q "Powered: yes"
}

get_mac() {
    bluetoothctl devices | awk -v name="$1" '{
        mac = $2
        $1 = ""; $2 = ""
        sub(/^[[:space:]]+/, "")
        if ($0 == name) print mac
    }' | head -1
}

is_connected() {
    bluetoothctl info "$1" | grep -q "Connected: yes"
}

print_main_menu() {
    if ! bt_powered; then
        echo "  Power On"
        return
    fi

    while IFS= read -r line; do
        [[ -z "$line" ]] && continue
        name=$(echo "$line" | sed 's/Device [^ ]* //')
        echo "󰂱  [connected] $name"
    done < <(bluetoothctl devices Connected)

    while IFS= read -r line; do
        [[ -z "$line" ]] && continue
        mac=$(echo "$line" | awk '{print $2}')
        name=$(echo "$line" | sed 's/Device [^ ]* //')
        is_connected "$mac" || echo "󰂯  [paired] $name"
    done < <(bluetoothctl devices Paired)

    echo "󰐷  Scan for Devices"
    echo "󰂲  Power Off"
}

handle_selection() {
    local sel="$1"

    case "$sel" in
        "  Power On")
            bluetoothctl power on
            notify "Bluetooth powered on"
            ;;

        "󰂲  Power Off")
            bluetoothctl power off
            notify "Bluetooth powered off"
            ;;

        "󰐷  Scan for Devices")
            notify "Scanning for 8 seconds..."
            bluetoothctl --timeout 8 scan on > /dev/null 2>&1

            declare -A paired_macs
            while IFS= read -r line; do
                [[ -z "$line" ]] && continue
                mac=$(echo "$line" | awk '{print $2}')
                paired_macs["$mac"]=1
            done < <(bluetoothctl devices Paired)

            found=0
            while IFS= read -r line; do
                [[ -z "$line" ]] && continue
                mac=$(echo "$line" | awk '{print $2}')
                name=$(echo "$line" | sed 's/Device [^ ]* //')
                if [[ -z "${paired_macs[$mac]+_}" ]]; then
                    echo "󰐿  [new] $name"
                    found=1
                fi
            done < <(bluetoothctl devices)

            [[ "$found" -eq 0 ]] && notify "No new devices found" && print_main_menu
            return
            ;;

        # Device action items — encoded as "ACTION|name"
        "DO:connect|"*)
            name="${sel#DO:connect|}"
            mac=$(get_mac "$name")
            [[ -z "$mac" ]] && notify "Device not found: $name" && print_main_menu && return
            notify "Connecting to $name..."
            bluetoothctl trust "$mac"
            bluetoothctl connect "$mac" && notify "Connected to $name" || notify "Failed to connect to $name"
            ;;

        "DO:disconnect|"*)
            name="${sel#DO:disconnect|}"
            mac=$(get_mac "$name")
            [[ -z "$mac" ]] && notify "Device not found: $name" && print_main_menu && return
            bluetoothctl disconnect "$mac" && notify "Disconnected $name" || notify "Failed to disconnect $name"
            ;;

        "DO:forget|"*)
            name="${sel#DO:forget|}"
            mac=$(get_mac "$name")
            [[ -z "$mac" ]] && notify "Device not found: $name" && print_main_menu && return
            bluetoothctl remove "$mac" && notify "Forgot $name" || notify "Failed to forget $name"
            ;;

        "DO:pair|"*)
            name="${sel#DO:pair|}"
            mac=$(get_mac "$name")
            [[ -z "$mac" ]] && notify "Could not find MAC for $name" && print_main_menu && return
            notify "Pairing with $name..."
            if bluetoothctl pair "$mac"; then
                bluetoothctl trust "$mac"
                bluetoothctl connect "$mac" && notify "Connected to $name" || notify "Paired but failed to connect to $name"
            else
                notify "Failed to pair with $name"
            fi
            ;;

        # Device selected — print its action submenu (no child rofi)
        *"[connected]"*)
            name=$(echo "$sel" | sed 's/.*\[connected\] //')
            echo "DO:disconnect|$name"
            echo "DO:forget|$name"
            echo "↩  Back"
            return
            ;;

        *"[paired]"*)
            name=$(echo "$sel" | sed 's/.*\[paired\] //')
            echo "DO:connect|$name"
            echo "DO:forget|$name"
            echo "↩  Back"
            return
            ;;

        *"[new]"*)
            name=$(echo "$sel" | sed 's/.*\[new\] //')
            echo "DO:pair|$name"
            echo "↩  Back"
            return
            ;;

        "↩  Back")
            ;;
    esac

    print_main_menu
}

if [[ -z "$1" ]]; then
    print_main_menu
else
    handle_selection "$1"
fi
