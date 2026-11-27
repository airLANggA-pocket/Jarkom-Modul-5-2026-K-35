#!/bin/bash
# Detect hostname
HOST=$(hostname)

case "$HOST" in

    Quarters)
        IP="10.81.0.2"
        NETMASK="255.255.254.0"
        GATEWAY="10.81.0.1"
        ;;

    Comm-Net)
        IP="10.81.2.2"
        NETMASK="255.255.255.0"
        GATEWAY="10.81.2.1"
        ;;

    Hangar-Crew)
        IP="10.81.3.2"
        NETMASK="255.255.255.128"
        GATEWAY="10.81.3.1"
        ;;

    Sachiel)
        IP="10.81.3.130"
        NETMASK="255.255.255.192"
        GATEWAY="10.81.3.129"
        ;;

    Pen-Pen)
        IP="10.81.3.194"
        NETMASK="255.255.255.224"
        GATEWAY="10.81.3.193"
        ;;

    Medic-Bay)
        IP="10.81.3.195"
        NETMASK="255.255.255.224"
        GATEWAY="10.81.3.193"
        ;;

    Relay-Node)
        IP="10.81.3.226"
        NETMASK="255.255.255.224"
        GATEWAY="10.81.3.225"
        ;;

    Garden-Staff)
        IP="10.81.4.2"
        NETMASK="255.255.255.224"
        GATEWAY="10.81.4.1"
        ;;

    Dock-Crew)
        IP="10.81.4.34"
        NETMASK="255.255.255.240"
        GATEWAY="10.81.4.33"
        ;;

    Entry-Plug)
        IP="10.81.4.50"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.49"
        ;;

    Dummy-Plug)
        IP="10.81.4.51"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.49"
        ;;

    Magi-Casper)
        IP="10.81.4.58"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.57"
        ;;

    Magi-Balthasar)
        IP="10.81.4.59"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.57"
        ;;

    Magi-Melchlor)
        IP="10.81.4.60"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.57"
        ;;

    Unit-00)
        IP="10.81.4.66"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.65"
        ;;

    Unit-01)
        IP="10.81.4.67"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.65"
        ;;

    Unit-02)
        IP="10.81.4.68"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.65"
        ;;

    Adam)
        IP="10.81.4.74"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.73"
        ;;

    Lilith)
        IP="10.81.4.75"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.73"
        ;;

    Armisael)
        IP="10.81.4.82"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.81"
        ;;

    Zeruel)
        IP="10.81.4.83"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.81"
        ;;

    Radar-Array)
        IP="10.81.4.90"
        NETMASK="255.255.255.248"
        GATEWAY="10.81.4.89"
        ;;

    Archive-Vault)
        IP="10.81.4.98"
        NETMASK="255.255.255.252"
        GATEWAY="10.81.4.97"
        ;;

    Spy)
        IP="10.81.4.102"
        NETMASK="255.255.255.252"
        GATEWAY="10.81.4.101"
        ;;

    Tokyo3-Core)
        IP="10.81.4.106"
        NETMASK="255.255.255.252"
        GATEWAY="10.81.4.105"
        ;;

    *)
        echo "Hostname $HOST tidak ditemukan!"
        exit 1
        ;;
esac

# Configure eth0
ip addr flush dev eth0
ip addr add "$IP"/"$NETMASK" dev eth0
ip link set eth0 up
ip route replace default via "$GATEWAY" dev eth0