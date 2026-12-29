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
![VM settings](screenshots/01-vm-settings.png)
![Port forwarding](screenshots/02-port-forwarding.png)
![Ubuntu first login](screenshots/03-ubuntu-first-login.png)
![SSH connection](screenshots/04-ssh-connection.png)

### Server setup
![PHP version](screenshots/05-php-version.png)
![Database created](screenshots/06-database-created.png)
![Apache config test](screenshots/07-apache-configtest.png)

### GLPI installation
![Requirements check 1](screenshots/08-requirements-check-1.png)
![Requirements check 2](screenshots/08-requirements-check-2.png)
![Dashboard](screenshots/09-dashboard.png)
![Users list](screenshots/10-users-list.png)

### Tickets
![Categories](screenshots/11-categories.png)
![Tickets list](screenshots/12-tickets-list.png)
![Ticket solution](screenshots/13-ticket-solution.png)

### Assets
![Computers list](screenshots/14-computers-list.png)
![Asset details](screenshots/15-asset-details.png)
![Ticket linked to printer](screenshots/16-ticket-linked-asset.png)

## Troubleshooting notes
- The VM stalled while booting. Resetting it allowed Ubuntu to start.
- The installer showed CPU soft lockup warnings during security updates on the limited hardware.
