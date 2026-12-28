# KUAVA Docker Hunt · The Last Transmission

**5 minutes · Work in pairs**

> “Tower, this is KUAVA 21. We’re five minutes from the airfield. Do you copy?”

Your partner turns up the radio. Static. A power cut has knocked the control tower offline, and the crew is waiting for a landing code.

You have five minutes to get the tower back on the air.

## Take your seats

Open the [LabEx Docker Playground](https://labex.io/playgrounds/docker), sign in and launch the lab. Copy both lines together into the lab terminal. Wait for **Hunt ready**.

```sh
image=$(docker images --format '{{.Repository}} {{.ID}}' | awk 'tolower($1) ~ /jenkins/ {print $2; exit}')
docker create --name tower --label kuava.hunt=tower --entrypoint /bin/sh "${image:-alpine:3.22}" -c 'printf "CODE: KUAVA-%.6s\n" "$(cat /proc/sys/kernel/random/uuid)"' && echo "Hunt ready"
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

> The tower runs in a Docker container. Check the full list of containers, including the ones that aren’t running. You’ll recognize ours by its name.
>
> When you start it, attach your terminal so you can hear the transmission. The tower sends the code once, then goes quiet.

Your partner picks up the radio. “KUAVA 21, stand by.”

**Find the code and show it to your instructor before the five minutes are up.**
