# KUAVA Docker Hunt · The Last Transmission

**5 minutes · Work in pairs**

> “Tower, this is KUAVA 21. We’re five minutes from the airfield. Do you copy?”

Your partner turns up the radio. Static. A power cut has knocked the control tower offline, and the crew is waiting for a landing code.

You have five minutes to get the tower back on the air.

## Take your seats

Open the [LabEx Docker Playground](https://labex.io/playgrounds/docker), sign in and launch the lab. Paste this line into the terminal and wait for **Hunt ready**.

```sh
curl -fsSL https://raw.githubusercontent.com/omarIbrahimov/kuava-docker-hunt/main/setup.sh | sh
```

## Recover the code

The last shift left a note beside the radio.

> The tower runs in a Docker container. Check the full list of containers, including the ones that aren’t running. You’ll recognize ours by its name.
>
> When you start it, attach your terminal so you can hear the transmission. The tower sends the code once, then goes quiet.

Your partner picks up the radio. “KUAVA 21, stand by.”

**Find the code and show it to your instructor before the five minutes are up.**
