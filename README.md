# nixos-config

This repository contains my personal [NixOS](https://nixos.org) configuration, managed with **Nix Flakes**.

## Repository Structure

```
.
├── flake.nix # Main flake definition
├── machines/ # Physical machines
├── profiles/ # Shared profiles for hosts and MicroVMs
```


### Hosts

Each machine has its own directory under `machines/`:

- **machines/host/** – The hypervisor and router
  - `default.nix` – Main NixOS configuration
  - `firewall/` – Firewall rules (nftables)
    - `default.nix` - Main firewall config
    - `bridge.nix` - Marking NFS clients
    - `input.nix` - Input rules
    - `output.nix` - Output rules
    - `forward.nix` - Forward rules
    - `nat-soruce.nix` - Soruce NAT rules
    - `nat-destination.nix` - Destination NAT rules
  - `microvm/` - MicroVM machines with services
    - `default.nix` – Managing all MicroVMs
    - `network.nix` – Networking setup
    - Each service has its own subdirectory with `default.nix` and `config.nix`:
      - `reverse_proxy/` - Entry to the services
      - `immich/` - Photos
      - `jellyfin/` - Movies and Series
      - `navidrome/` - Music
  - `network/` – Network configuration
    - `default.nix` - Host and domain name; sysctl forwarding
    - `interfaces.nix` - Interface and VLAN configuration
    - `netdevs.nix` - Virtual interfaces
    - `networks.nix` - IP addresses and routing table (DHCP server (soon))
    - `vlan.nix` - VLAN definitions
    - `wireguard.nix` - VPN configuration
  - `services/` - Configuration of the services
    - `default.nix` - Selecting the services
    - `avahi.nix` - mDNS reflection
    - `ddclient.nix` - DynDNS client
    - `dnsmasq.nix` - DHCP and DNS server
    - `nfs.nix` - Configuration of NFS exports
    - `ntopng.nix` - Network traffic analysis
    - `ssh.nix` - SSH service
    - `libvirt.nix` - Legacy virtualization
    - `unbound.nix` - DNS server (soon)
  - `hardware-configuration.nix` – Auto-generated hardware config
  - `users.nix` - User configurations
  - `packages.nix` – Installed packages
  - `zfs.nix` – ZFS configuration

### Profiles

Shared configurations for different host types located in `profiles/`:

- `base/` – Base configuration (locale, hosts)
- `microvm/` – MicroVM-specific roles
- `nix/` - Nix configuration
