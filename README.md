# KUAVA Docker Hunt

**5 minutes · Work in pairs**

The control tower is offline. Start it and show the instructor the `CODE` line.

### Set up once

Open [LabEx Docker Playground](https://labex.io/playgrounds/docker), sign in and click **Open Docker Lab**. In the lab terminal, paste this line and wait for **Hunt ready**.

```sh
curl -fsSL https://raw.githubusercontent.com/omarIbrahimov/kuava-docker-hunt/main/setup.sh | sh
```

### 1. Find the tower

List all containers, including the ones that haven’t started yet.

```sh
docker ps -a
```

Look for `tower` in the **NAMES** column. Its status should be `Created`.

### 2. Start the tower

```sh
docker start -a tower
```

The `-a` flag here attaches your terminal to the container so you can read its transmission. Show your partner the code, then show the instructor.

The tower exits after printing the code. That’s expected.
