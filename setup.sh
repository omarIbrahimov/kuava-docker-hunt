#!/bin/sh
set -eu
image=$(docker images --format '{{.Repository}} {{.ID}}' | awk 'tolower($1) ~ /jenkins/ {print $2; exit}')
stations=$(printf '%s\n' radar-21 tower-12 tower-21 relay-21 tower-20 |
  awk 'BEGIN {srand()} {print rand(), $0}' | sort -n | cut -d ' ' -f2)
for station in $stations; do
  if docker container inspect "$station" >/dev/null 2>&1; then
    [ "$(docker inspect -f '{{ index .Config.Labels "kuava.hunt" }}' "$station")" = flight21 ] && continue
    echo "Name already taken: $station. Use a fresh lab." >&2
    exit 1
  fi
  docker create --name "$station" --label kuava.hunt=flight21 -e STATION="$station" \
    --entrypoint /bin/sh "${image:-alpine:3.22}" -c '
      if [ "${STATION%-*}" = tower ] && [ "${STATION#*-}" = 21 ]; then
        printf "CODE: KUAVA-%.6s\n" "$(cat /proc/sys/kernel/random/uuid)"
      else
        echo DEADEND
      fi' >/dev/null
done
echo "Hunt ready"
