# GLPI Ticketing and Asset Management Lab

A help desk lab using GLPI, an open-source IT service management system, installed on Ubuntu Server in VirtualBox.

## Environment
- VirtualBox VM `GLPI01` (2 GB RAM, 25 GB disk, NAT with port forwarding)
- Ubuntu Server 26.04.1 LTS
- Apache, MariaDB, PHP 8.5
- GLPI 12.0.3

## What I did
- Installed Ubuntu Server and managed it over SSH
- Set up Apache, PHP and a MariaDB database for GLPI
- Changed the default account passwords
- Created ticket categories and two test users
- Handled 5 support tickets with priorities, statuses and solutions
- Added computers, a printer and monitors, and assigned them to users
- Linked a printer ticket to the affected device

## Screenshots

### Virtual machine and Ubuntu
![VM settings](01-vm-settings.png)
![Port forwarding](02-port-forwarding.png)
![Ubuntu first login](03-ubuntu-first-login.png)
![SSH connection](04-ssh-connection.png)

### Server setup
![PHP version](05-php-version.png)
![Database created](06-database-created.png)
![Apache config test](07-apache-configtest.png)

### GLPI installation
![Requirements check 1](08-requirements-check-1.png)
![Requirements check 2](08-requirements-check-2.png)
![Dashboard](09-dashboard.png)
![Users list](10-users-list.png)

### Tickets
![Categories](11-categories.png)
![Tickets list](12-tickets-list.png)
![Ticket solution](13-ticket-solution.png)

### Assets
![Computers list](14-computers-list.png)
![Asset details](15-asset-details.png)
![Ticket linked to printer](16-ticket-linked-asset.png)
