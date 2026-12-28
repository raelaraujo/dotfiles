#!/usr/bin/env bash

# Power Menu - Dracula
# Poweroff | Reboot | Logout | Hibernate | Suspend

dir="$HOME/.config/rofi/powermenu/type-2"
theme="style-2"

# Icons
shutdown=""
reboot=""
logout="󰍃"
hibernate="zZ"
suspend=""

yes=""
no=""

# Main menu
rofi_cmd() {
    rofi -dmenu \
        -theme "${dir}/${theme}.rasi"
}

# Confirmation menu
confirm_cmd() {
    rofi -dmenu \
        -theme "${dir}/${theme}.rasi" \
        -theme-str '
            window {
                width: 350px;
            }
            mainbox {
                children: [ "listview" ];
            }
            listview {
                columns: 2;
                lines: 1;
                spacing: 10px;
            }
            element {
                padding: 15px;
            }
            element-text {
                horizontal-align: 0.5;
            }
        '
}

confirm_exit() {
    printf '%s\n%s\n' "$yes" "$no" | confirm_cmd
}

# Execute action
run_cmd() {
    local action="$1"

    selected="$(confirm_exit)"

    [[ "$selected" != "$yes" ]] && exit 0

    case "$action" in
        poweroff) systemctl poweroff ;;
        reboot) systemctl reboot ;;
        logout) hyprctl dispatch 'hl.dsp.exit()' ;;
        hibernate) systemctl hibernate ;;
        suspend) systemctl suspend ;;
    esac
}

# Menu options
chosen="$(printf '%s\n' \
    "$shutdown" \
    "$reboot" \
    "$logout" \
    "$hibernate" \
    "$suspend" | rofi_cmd)"

# Selected action
case "$chosen" in
    "$shutdown") run_cmd poweroff ;;
    "$reboot") run_cmd reboot ;;
    "$logout") run_cmd logout ;;
    "$hibernate") run_cmd hibernate ;;
    "$suspend") run_cmd suspend ;;
esac

