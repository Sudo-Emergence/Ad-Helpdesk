# Creates one folder and SMB share per department.
# Inherited permissions are removed, then only the department group,
# Domain Admins and SYSTEM get access (least privilege).
#
# Fix worth knowing: "CORP\GG-$dept:(OI)(CI)M" fails to parse because
# PowerShell reads "$dept:" as a drive-qualified variable. Use ${dept}.
foreach ($dept in "HR","Sales","IT") {
    New-Item -Path "C:\Shares\$dept" -ItemType Directory -Force
    icacls "C:\Shares\$dept" /inheritance:r
    icacls "C:\Shares\$dept" /grant "CORP\GG-${dept}:(OI)(CI)M" "CORP\Domain Admins:(OI)(CI)F" "SYSTEM:(OI)(CI)F"
    New-SmbShare -Name $dept -Path "C:\Shares\$dept" -FullAccess "CORP\GG-$dept","CORP\Domain Admins"
}

# Test file in each share
foreach ($d in "HR","Sales","IT") { Set-Content "C:\Shares\$d\welcome.txt" "Welcome to the $d share" }
