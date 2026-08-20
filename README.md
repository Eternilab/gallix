Gallix Hardening
________________


Gallix Hardening est une collection de roles Ansible pour Linux, permettant de configurer et sécuriser un poste Linux.

# Note 

Dans la version actuelle, les rôles ont été développéis pour Debian Trixie (13) et peuvent ne pas être compatibles avec les autres versions de Debian ou Ubuntu/


# Pré-requis 

Ansible version TLD
ansible-galaxy
Commande ```make```


# Installation

Cloner le projet

Installer les dépendances
```bash
make depends
```

# Configuration


- group_vars/all
- hosts_vars/EXAMPLE

Playbook site.yml

Fichier d'inventaire : hosts.yml

# TODO

- Définir des variables par défaut :

ie : ```"{{ some_variable | default('default_value') }}"```

# TECHNICAL REQUIREMENTS

- ansible server
- dns server (2 is better)
- ipv4 lan
- ipv4 admin network
- ntp server
- smtp server
- admin email


# OPTIONNAL

- ipv6 network
- domainanme
- PKI
- syslog server
- proxy
- monitoring server (zabbix, ...)
- ssh_admin keys
- Repository Mirror 


# Site configuration
- subnets
- Timezone
- lang ?

# Références documentaires

* [https://www.eternilab.com/gallix/ Présentation de Gallix sur le site d'Eternilab]
* [https://messervices.cyber.gouv.fr/documents-guides/guide_hygiene_informatique_anssi.pdf ANSSI - 01/09/2017 - Guide d’Hygiène Informatique (GHI) v2.0]
* [https://messervices.cyber.gouv.fr/documents-guides/fr_np_linux_configuration-v2.0.pdf ANSSI - 03/10/2022 - Recommandations de configuration  d'un système GNU/LINUX (BP-028)]
* [https://downloads.cisecurity.org/#/ Guides CIS]
* [https://www.legifrance.gouv.fr/download/pdf/circ?id=39217 SGDSN/ANSSI - 2015 - Instruction interministérielle relative à la protection des systèmes d'informations sensibles (II901)]
* [https://cyber.gouv.fr/documents/389/ANSSI_PAMS_referentiel_v1.1_vFR.pdf ANSSI - 06/10/2022 - Référentiel d’exigences des Prestataires d’administration et de maintenance sécurisées (PAMS) v1.1]
* [https://cyber.gouv.fr/documents/388/secnumcloud-referentiel-exigences-v3.2.pdf ANSSI - 08/03/2022 - Référentiel d’exigences des prestataires de services sécurisés d'information en nuage (SecNumCloud) v3.2]


# Licence

Copyright (C) 2026 Eternilab <support@eternilab.com>
SPDX-License-Identifier: CECILL-2.1
See LICENCES/

# Contact

Eternilab - @eternilab - gallix@eternilab.com
