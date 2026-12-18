# Restic Backup — NixOS Configuration

## Overview

Restic-based backup between a client (`host`) and a backup server (`backup`).

- The client defines which data to back up.
- `/tank` is the backup source.
- The backup server provides storage.
- Restic handles encryption and deduplication.
- The client can add backups but cannot delete existing ones.
- Backup execution is currently manual.
- No dependency on ZFS or any specific filesystem technology.
- Automatic scheduling and server-controlled execution may be added later.

## Setup

| System | Role |
|---|---|
| `host` | Backup client |
| `backup` | Backup server |
| `/tank` | Backup source on `host` |
| `/var/lib/restic` | Repository storage on `backup` |
| `restic` | Backup engine |
| `rest-server` | REST backend |

## Backup Server (`backup`)

The backup server provides an append-only REST endpoint.

```nix
services.restic.server = {
  enable = true;
  listenAddress = "8000";
  dataDir = "/var/lib/restic";
  appendOnly = true;
  privateRepos = true;
  htpasswd-file = "/root/secrets/htpasswd";
};
```

The client can create backups but cannot delete existing repository data.

The server retains administrative access for repository maintenance and retention management.

## Client (`host`)

The client backs up `/tank`.

```nix
{ config, pkgs, ... }:

{
  services.restic.backups.tank = {
    paths = [ "/tank" ];
    repository = "rest:http://backup:8000/host";
    passwordFile = "/root/secrets/restic-password";
    environmentFile = "/root/secrets/restic-rest.env";
    initialize = false;
    timerConfig = null;
  };
}
```

The service has no timer and is not started automatically.

### Manual Execution

Start a backup:

```bash
sudo systemctl start restic-backups-tank.service
```

Check status and logs:

```bash
systemctl status restic-backups-tank.service
journalctl -u restic-backups-tank.service
```

## Repository

Initialize the repository once on the backup server:

```bash
export RESTIC_REPOSITORY=/var/lib/restic/host
export RESTIC_PASSWORD_FILE=/root/secrets/restic-password

restic init
```

The backup server uses administrative access for retention and maintenance.
