# Administrator password reset - old password not required (run as Administrator)
# Never write the temporary password into a script or ticket
$newPassword = Read-Host "Enter new temporary password" -AsSecureString
Set-LocalUser -Name "jdoe" -Password $newPassword
