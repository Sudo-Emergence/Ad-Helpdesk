# Bulk-creates users from users.csv (FirstName,LastName,Department).
# Username = first initial + surname, e.g. Aisha Khan -> akhan.
# Each user goes in their department OU and security group and must
# change their password at first logon.
#
# NOTE: the lab was run with a throwaway temporary password. This public
# version prompts for it instead of hardcoding one in the repo.
Import-Module ActiveDirectory

$pw    = Read-Host "Temporary password for new users" -AsSecureString
$users = Import-Csv "$PSScriptRoot\users.csv"

foreach ($u in $users) {
    $sam  = ($u.FirstName.Substring(0,1) + $u.LastName).ToLower()
    $path = "OU=$($u.Department),OU=CorpUsers,DC=corp,DC=local"

    New-ADUser -Name "$($u.FirstName) $($u.LastName)" -GivenName $u.FirstName -Surname $u.LastName -SamAccountName $sam -UserPrincipalName "$sam@corp.local" -Department $u.Department -Path $path -AccountPassword $pw -ChangePasswordAtLogon $true -Enabled $true

    Add-ADGroupMember -Identity "GG-$($u.Department)" -Members $sam
    Write-Host "Created $sam in $($u.Department)"
}
