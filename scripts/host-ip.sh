#!/usr/bin/env bash

# Get the IPv4 address of the outgoing interface
target=1.1.1.1

case "$(uname -s)" in
Linux)
  ip -4 route get "$target" 2>/dev/null |
    awk '{
        for (i = 1; i < NF; i++) {
          if ($i == "src") {
            print $(i + 1)
            exit
          }
        }
      }'
  ;;

Darwin)
  iface=$(
    /sbin/route -n get -inet "$target" 2>/dev/null |
      awk '$1 == "interface:" { print $2; exit }'
  )

  [ -n "$iface" ] || exit 0

  /sbin/ifconfig "$iface" 2>/dev/null |
    awk '$1 == "inet" { print $2; exit }'
  ;;
esac
