# Ticket 4: Employee leaves

| | |
|---|---|
| **User** | Daniel Lopez (Sales), `dlopez` |
| **Priority** | High (security) |
| **Time taken** | 2 min 35 s (scripted in PowerShell) |

**Request:** The leaver's access must be removed today.

**Steps**
1. Recorded the "before" state (enabled, member of `GG-Sales`):
   ```powershell
   Get-ADUser dlopez -Properties Enabled, MemberOf | Select Name, Enabled, DistinguishedName, MemberOf
   ```
   ![Before](../screenshots/s4-before.png)
2. Disabled the account and removed every group membership:
   ```powershell
   Disable-ADAccount -Identity dlopez
   Get-ADUser dlopez -Properties MemberOf | Select -Expand MemberOf | ForEach-Object { Remove-ADGroupMember -Identity $_ -Members dlopez -Confirm:$false }
   ```
   ![Disabled and de-grouped](../screenshots/s4-disable-and-remove.png)
3. [Moved the user to the Disabled OU, confirm and add a screenshot]:
   ```powershell
   Get-ADUser dlopez | Move-ADObject -TargetPath "OU=Disabled,DC=corp,DC=local"
   ```
4. Tested sign-in.

**Verification:** `Enabled` is `False`, no group memberships remain, and sign-in shows "Your account has been disabled. Please see your system administrator."

![Disabled login](../screenshots/s4-disabled-login.png)

**Notes:** Disable first and delete only after the retention period, in case someone needs the data or an audit needs the record. A real offboarding also covers email, VPN, equipment and handing data to the manager. See [`checklists/offboarding.md`](../checklists/offboarding.md).
