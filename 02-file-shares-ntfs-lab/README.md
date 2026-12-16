# File Shares and NTFS Permissions Lab

[← Back to all labs](../README.md)

A hands-on lab on sharing folders from a Windows file server and controlling access by department with NTFS permissions and Active Directory security groups. It builds on the [Active Directory lab](../01-active-directory-lab/). All accounts and data are lab-only test data.

## Lab environment

| Component | Details |
|---|---|
| Hypervisor | Oracle VirtualBox 7.2 |
| DC01 | Windows Server 2022, domain controller for `lab.local` |
| SRV01 | Windows Server 2022, domain member acting as the file server |
| Security groups | `HR-Team`, `Sales-Team`, `IT-Support` (created in the Active Directory lab) |

## 1. Folder structure

On SRV01, I created `C:\Shares\Company` with four subfolders: `HR`, `Sales`, `IT` and `Public`, and added a small text file to each one for testing.

![Folder structure](screenshots/01-folder-structure.png)

## 2. Sharing the folder

I shared `Company` as `\\SRV01\Company` and set the share permission to Everyone: Full Control. Access is then controlled by NTFS permissions. When share and NTFS permissions conflict, the more restrictive one applies.

![Share permissions](screenshots/02-share-settings.png)

## 3. NTFS permissions

For each department folder, I disabled inheritance, converted the inherited permissions into explicit ones, removed every entry except `SYSTEM` and `Administrators`, and granted **Modify** to the matching security group only:

| Folder | Group |
|---|---|
| HR | `HR-Team` |
| Sales | `Sales-Team` |
| IT | `IT-Support` |
| Public | Default inherited permissions (unchanged) |

Permissions are assigned to groups instead of individual users, so a new employee gets the right access when added to the group.

![NTFS permissions on the HR folder](screenshots/03-ntfs-permissions-hr.png)

## 4. Testing access

I signed in to SRV01 with a domain user from the IT department and opened the share. The IT folder opens and accepts new files, while the HR folder is denied. I repeated the test with a user from the HR department, who could open the HR folder.

![Access allowed to the IT folder](screenshots/04-access-allowed.png)
![Access denied to the HR folder](screenshots/05-access-denied.png)

## Skills demonstrated

- Creating and sharing folders on Windows Server
- NTFS permissions and permission inheritance
- Share permissions vs NTFS permissions
- Using Active Directory security groups for access control
- Testing and verifying access with domain users

## Troubleshooting notes

- **Cannot remove inherited entries:** The Remove button did not work until I disabled inheritance and chose to convert inherited permissions into explicit ones.
- **Permission granted to a user instead of a group:** I first added a single user to a folder, then removed it and granted the permission to the security group.
- **Unclear denial message:** Browsing the local path showed an elevation prompt because `Administrators` still had access. Opening the network path `\\SRV01\Company\HR` showed a clear "You do not have permission" error.
