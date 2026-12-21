# Creates the OU structure and one global security group per department.
# Run once, as Administrator, on the domain controller (corp.local).
$base = "DC=corp,DC=local"

New-ADOrganizationalUnit -Name "CorpUsers"    -Path $base
New-ADOrganizationalUnit -Name "Groups"       -Path $base
New-ADOrganizationalUnit -Name "Workstations" -Path $base
New-ADOrganizationalUnit -Name "Disabled"     -Path $base

foreach ($dept in "IT","HR","Sales") {
    New-ADOrganizationalUnit -Name $dept -Path "OU=CorpUsers,$base"
    New-ADGroup -Name "GG-$dept" -GroupScope Global -Path "OU=Groups,$base"
}
