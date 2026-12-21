# Help desk command cheat sheet (from the five tickets)

```powershell
# Ticket 1: lockout
Search-ADAccount -LockedOut | Select Name, SamAccountName
Unlock-ADAccount -Identity akhan

# Ticket 2: password reset (then verify the flag took effect)
$new = ConvertTo-SecureString "<temporary password>" -AsPlainText -Force
Set-ADAccountPassword -Identity akhan -Reset -NewPassword $new
Set-ADUser -Identity akhan -ChangePasswordAtLogon $true
Get-ADUser akhan -Properties PasswordLastSet | Select Name, PasswordLastSet

# Ticket 3: new hire
Add-ADGroupMember -Identity "GG-Sales" -Members jtodd

# Ticket 4: leaver
Get-ADUser dlopez -Properties Enabled, MemberOf | Select Name, Enabled, DistinguishedName, MemberOf
Disable-ADAccount -Identity dlopez
Get-ADUser dlopez -Properties MemberOf | Select -Expand MemberOf | ForEach-Object { Remove-ADGroupMember -Identity $_ -Members dlopez -Confirm:$false }
Get-ADUser dlopez | Move-ADObject -TargetPath "OU=Disabled,DC=corp,DC=local"

# Ticket 5: can't open a share
Get-ADPrincipalGroupMembership akhan | Select Name
Add-ADGroupMember -Identity "GG-HR" -Members akhan

# Policy checks
gpupdate /force
gpresult /r
```
