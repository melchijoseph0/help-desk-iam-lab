# Help Desk & IAM Support Lab

A hands-on identity and access management lab completed on Windows 10 Home using Windows PowerShell. This project simulates core help desk and IAM tasks: user onboarding, group-based access, password resets, folder permissions, network diagnostics, and offboarding — each documented as a support ticket.

## Skills Demonstrated
- Windows PowerShell administration
- Local user account provisioning and deprovisioning
- Group-based access control
- NTFS folder permissions (icacls)
- Administrator password reset procedure
- Network diagnostics (ipconfig, ping, nslookup)
- DNS A / AAAA record verification
- Ticket documentation with priority and escalation criteria
- Error-message troubleshooting

## Tickets Completed
1. **Account provisioning** — Created a new user account with PowerShell after the Local Users and Groups GUI tool was unavailable on Windows 10 Home.
2. **Group-based access** — Created a security group, added the user, and verified membership.
3. **Password reset** — Reset a user password as administrator without the old password.
4. **Folder permissions** — Granted the group Modify permission on a shared folder with icacls and verified the ACL.
5. **Network diagnostics** — Verified IP configuration, gateway, internet connectivity (ping), and DNS resolution (nslookup).
6. **Account deprovisioning** — Disabled the account instead of deleting it, preserving the record for audit, and verified it was disabled.

Full details: [ticket-log.md](ticket-log.md)

## Scripts
- `scripts/create-user.ps1` — Provision a new local user account
- `scripts/create-group-add-member.ps1` — Create a group and add a member
- `scripts/reset-password.ps1` — Administrator password reset
- `scripts/folder-permissions.ps1` — Grant group folder permissions with icacls
- `scripts/network-check.ps1` — ipconfig, ping, and nslookup diagnostics
- `scripts/disable-user.ps1` — Deprovision an account by disabling it

## Security Notes
- Temporary passwords are entered as secure strings and are never written into scripts, tickets, or documentation.
- Accounts are disabled rather than deleted at offboarding to preserve audit history.
- Permissions are granted to groups, not individuals, following least-privilege and role-based access principles.

## Environment
Windows 10 Home, Windows PowerShell (run as Administrator)
