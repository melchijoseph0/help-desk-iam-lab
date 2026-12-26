# Create a security group and add a member (run as Administrator)
New-LocalGroup -Name "HelpDeskLab" -Description "Help desk lab access group"
Add-LocalGroupMember -Group "HelpDeskLab" -Member "jdoe"

# Verify membership
Get-LocalGroupMember -Group "HelpDeskLab"
