# KUAVA Docker Hunt · The Last Transmission

**5 minutes · Work in pairs**

> “Tower, this is KUAVA 21. We’re five minutes from the airfield. Do you copy?”

Your partner turns up the radio. Static. A power cut has knocked the control tower offline, and the crew is waiting for a landing code.

You have five minutes to get the tower back on the air.

## Take your seats

Open the [LabEx Docker Playground](https://labex.io/playgrounds/docker), sign in and launch the lab. Copy the whole block into the lab terminal and wait for **Hunt ready**.

```sh
sh <<'HUNT'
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
HUNT
```

<details>
<summary>Already using Docker on your laptop? Use this setup instead.</summary>

Run this once in a Bash terminal with GitHub access.

```sh
curl -fsSL https://raw.githubusercontent.com/omarIbrahimov/kuava-docker-hunt/main/setup.sh | sh
```

</details>

## Recover the code

The last shift left a note beside the radio.

> Five stations are offline. List all containers, including the ones that haven’t started. Look for the station the pilot called, paired with the flight number. Watch out for reversed digits.
>
> Start your choice with your terminal attached. If you hear **DEADEND**, try another station. The right one will transmit the landing code and go quiet.

Your partner picks up the radio. “KUAVA 21, stand by.”

**Find the code and show it to your instructor before the five minutes are up.**
