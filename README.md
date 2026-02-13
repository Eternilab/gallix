# Gallix

Ansible collection to harden Debian Trixie

## Installation

Clone the repository and install dependencies:
```bash
make depends
```

## Configuration

- group_vars/gallix
- hosts_vars/EXAMPLE

Playbook gallix.yml
Fichier d'inventaire : hosts

## TODO
- Définir des variables par défaut :

ie : ```"{{ some_variable | default('default_value') }}"```

## TECHNICAL REQUIREMENTS
- ansible server
- dns server (2 is better)
- ipv4 lan
- ipv4 admin network
- ntp server
- smtp server
- admin email


## OPTIONNAL
- ipv6 network
- domainanme
- PKI
- syslog server
- proxy
- monitoring server (zabbix, ...)
- ssh_admin keys

## Site configuration
- subnets
- Timezone
- lang ?

## Licence

Copyright (C) 2024 Eternilab <support@eternilab.com>
SPDX-License-Identifier: CECILL-2.1
See LICENCES/
