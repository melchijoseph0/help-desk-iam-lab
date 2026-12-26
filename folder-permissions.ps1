# Grant a group Modify permission on a shared folder (run as Administrator)
New-Item -ItemType Directory -Path "C:\HelpDeskLab" -Force
icacls "C:\HelpDeskLab" /grant "HelpDeskLab:(OI)(CI)M"

# Verify the ACL
icacls "C:\HelpDeskLab"
