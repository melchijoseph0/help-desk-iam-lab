# Deprovision an account: disable, do not delete (preserves audit record)
Disable-LocalUser -Name "jdoe"

# Verify Enabled = False
Get-LocalUser -Name "jdoe"
