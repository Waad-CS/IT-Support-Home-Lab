# Lab 03: PowerShell Automation - Bulk Active Directory User Creation

## Overview
This lab automates user onboarding in the `lab.local` Active Directory domain. A PowerShell script reads new employees from a CSV file, creates each account in the correct Organizational Unit (OU), and adds it to the matching security group. This replaces repetitive manual work in Active Directory Users and Computers, which is a common task for help desk and IT support teams.

## Environment
- Windows Server 2022 domain controller (DC01), VirtualBox
- Domain: `lab.local`
- OUs: IT, HR, Sales
- Security groups: IT-Support, HR-Team, Sales-Team

## What the script does
1. Reads `newusers.csv` (FirstName, LastName, Username, Department).
2. Prompts for a temporary password at runtime, so no password is stored in the script or in this repository.
3. Skips any user whose username already exists, so the script can be run more than once safely.
4. Creates the account in the OU that matches the department.
5. Forces a password change at first logon.
6. Adds the user to the department's security group.

## Files
- [`Create-ADUsers.ps1`](Create-ADUsers.ps1): the script
- [`newusers.csv`](newusers.csv): sample data (fictional users)
- [`screenshots/`](screenshots/): evidence of each step

## Steps and results

### 1. Prepare the CSV file
Five fictional users across three departments.

![CSV file](screenshots/01-csv-file.png)

### 2. Write the script
![Script](screenshots/02-script-code.png)

### 3. Run the script
Five accounts were created.

![Script output](screenshots/03-script-output.png)

### 4. Run it again (duplicate check)
All five users were skipped because they already exist, confirming that the script does not create duplicates.

![Rerun skipped](screenshots/04-script-rerun-skipped.png)

### 5. Verify with PowerShell
Users were confirmed in the IT, HR and Sales OUs with `Get-ADUser`.

![Verification](screenshots/05-verify-powershell.png)

### 6. Verify in Active Directory Users and Computers
New users appear in their OUs.

![Users in AD](screenshots/06-users-in-ad.png)

### 7. Verify group membership
Each user was added to the security group of their department.

![Group membership](screenshots/07-verify-groups.png)

## Skills demonstrated
- PowerShell scripting (variables, hash tables, loops, conditions)
- Active Directory administration with the ActiveDirectory module
- Bulk user provisioning from CSV
- Secure handling of credentials (`Read-Host -AsSecureString`)
- Idempotent scripting and verification
