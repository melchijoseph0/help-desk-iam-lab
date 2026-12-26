# Help Desk & IAM Support Lab — Ticket Log
Melchisedek Joseph — Completed 2026-12-26
Environment: Windows 10 Home, Windows PowerShell (Administrator)

## Ticket 1 — Account provisioning (onboarding)
- Priority: Medium
- Issue: New test employee account needed
- Steps: Attempted Local Users and Groups (lusrmgr.msc); tool unavailable on Windows 10 Home edition. Pivoted to PowerShell. Ran Get-LocalUser to audit existing accounts (built-in Administrator and Guest disabled). Created local user account with full name and description using New-LocalUser with secure-string temporary password.
- Resolution: Account created and enabled. Verified with Get-LocalUser.
- Escalation: No

## Ticket 2 — Group-based access
- Priority: Medium
- Issue: User needs shared resource access via group membership
- Steps: Created HelpDeskLab security group with New-LocalGroup. Added user with Add-LocalGroupMember. Verified membership with Get-LocalGroupMember.
- Resolution: Group created, user is member. Permissions can now be granted to group instead of individual.
- Escalation: No

## Ticket 3 — Password reset
- Priority: High (user locked out)
- Issue: User forgot password
- Steps: Verified account exists. Reset password as administrator using Set-LocalUser with secure-string temporary password, without needing old password.
- Resolution: Password reset complete. Security note: temporary passwords must never be shared or documented in tickets.
- Escalation: No

## Ticket 4 — Folder permissions
- Priority: Medium
- Issue: Shared folder access for HelpDeskLab group
- Steps: Created C:\HelpDeskLab directory. Granted group Modify permission with icacls /grant, inheritable to subfolders/files. Verified ACL with icacls.
- Resolution: HelpDeskLab group has (M) Modify permission confirmed in ACL output.
- Escalation: No

## Ticket 5 — Network connectivity check
- Priority: Medium
- Issue: Verify workstation network health
- Steps: ipconfig showed Wi-Fi connected, private 10.x IPv4 address, default gateway present (DHCP working, no APIPA 169.254 address). ping 8.8.8.8: 4 sent, 4 received, 0% loss, 11ms average. nslookup google.com returned IPv4 (A) and IPv6 (AAAA) records.
- Resolution: Connectivity and DNS healthy. No fault found.
- Escalation: No

## Ticket 6 — Account deprovisioning (offboarding)
- Priority: High (access removal)
- Issue: Test employee departed, access must be removed
- Steps: Disabled account with Disable-LocalUser rather than deleting, preserving account for audit. Verified Enabled = False with Get-LocalUser.
- Resolution: Account disabled, login blocked, record retained.
- Escalation: No

## Skills demonstrated
Windows PowerShell local account administration, group-based access control, NTFS folder permissions (icacls), password reset procedure, network diagnostics (ipconfig/ping/nslookup), DNS A/AAAA verification, ticket documentation with priority and escalation criteria, error-message troubleshooting (edition limitation, user-not-found).
