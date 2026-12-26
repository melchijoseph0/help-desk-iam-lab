# Provision a new local user account (run PowerShell as Administrator)
# Audit existing accounts first
Get-LocalUser

$username = "jdoe"
$fullName = "John Doe"
$password = Read-Host "Enter temporary password" -AsSecureString

New-LocalUser -Name $username -FullName $fullName -Password $password -Description "Help desk lab test account"

# Verify
Get-LocalUser -Name $username
