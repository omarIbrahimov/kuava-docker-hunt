#!/bin/sh
set -eu

if docker container inspect tower >/dev/null 2>&1; then
    if [ "$(docker inspect --type container --format '{{ index .Config.Labels "kuava.hunt" }}' tower)" = "tower" ]; then
        echo "The hunt is already set up. Start with docker ps -a"
        exit 0
    fi
    echo "A different container already uses the name tower. Use a fresh LabEx session." >&2
    exit 1
fi

docker create --name tower --label kuava.hunt=tower alpine:3.22 sh -c '
    echo "Control tower online. Transmission received."
    printf "CODE: KUAVA-%.6s\n" "$(cat /proc/sys/kernel/random/uuid)"
' >/dev/null

echo "Hunt ready. Find the control tower with docker ps -a"
