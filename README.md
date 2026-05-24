# Backend Stack (Podman Compose)

This repository contains two Podman Compose services:

- PostgreSQL: [docker-compose.postgres.yml](docker-compose.postgres.yml)
- Portainer: [docker-compose.portainer.yml](docker-compose.portainer.yml)

## Prerequisites

1. Install Podman and podman-compose.
2. Start the rootless Podman socket (required by Portainer mapping in this project):

```bash
systemctl --user enable podman.socket
systemctl --user start podman.socket
systemctl --user status podman.socket
```

3. Confirm the socket exists:

```bash
ls -la /run/user/$(id -u)/podman/podman.sock
```

Note: `docker-compose.portainer.yml` maps `/run/user/1000/podman/podman.sock`. If your UID is not `1000`, update that path in [docker-compose.portainer.yml](docker-compose.portainer.yml).

## Run PostgreSQL Only

1. Start the PostgreSQL service:

```bash
podman-compose -f docker-compose.postgres.yml up -d
```

2. Check container status:

```bash
podman ps --filter name=postgres-db
```

3. View logs:

```bash
podman logs -f postgres-db
```

4. Stop PostgreSQL:

```bash
podman-compose -f docker-compose.postgres.yml down
```

## Run Portainer Only

1. Ensure Podman socket is active (see prerequisites).
2. Start Portainer:

```bash
podman-compose -f docker-compose.portainer.yml up -d
```

3. Check container status:

```bash
podman ps --filter name=portainer
```

4. Open Portainer in your browser:

```text
http://localhost:9000
```

5. View logs:

```bash
podman logs -f portainer
```

6. Stop Portainer:

```bash
podman-compose -f docker-compose.portainer.yml down
```

## Run All Services Together

Use the helper script:

```bash
chmod +x init.sh
./init.sh
```

This runs:

```bash
podman-compose -f docker-compose.postgres.yml -f docker-compose.portainer.yml up -d
```

## Common Management Commands

Show running containers:

```bash
podman ps
```

Stop and remove all stack containers:

```bash
podman-compose -f docker-compose.postgres.yml -f docker-compose.portainer.yml down
```

List volumes created by this stack:

```bash
podman volume ls | grep -E 'postgres_data_volume|portainer_data_volume'
```
