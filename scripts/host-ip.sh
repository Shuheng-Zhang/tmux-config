#!/usr/bin/env bash

# Get the IPv4 address of the default-route interface
ip -4 route get 1.1.1.1 2>/dev/null |
  awk '{
        for (i = 1; i <= NF; i++) {
            if ($i == "src") {
                print $(i + 1)
                exit
            }
        }
    }'
