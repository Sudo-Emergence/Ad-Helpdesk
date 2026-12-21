# Ticket 5: "I can't open the shared folder"

| | |
|---|---|
| **User** | Aisha Khan (HR), `akhan` |
| **Priority** | Medium |
| **Time taken** | About 4 minutes (denied at 11:03, restored at 11:07) |

**Symptom:** Access Denied on `\\DC01\HR`, including when opening `welcome.txt`.

**Reproducing it:** removed the user from the HR group.

```powershell
Remove-ADGroupMember -Identity "GG-HR" -Members akhan -Confirm:$false
```
![Removed from group](../screenshots/s5-removed-from-group.png)
![Access denied](../screenshots/s5-access-denied.png)

**Diagnosis:** `Get-ADPrincipalGroupMembership akhan` listed only `Domain Users`. She was missing from `GG-HR`.

**Fix:**
```powershell
Add-ADGroupMember -Identity "GG-HR" -Members akhan
```
![Diagnose and fix](../screenshots/s5-diagnose-and-fix.png)

Then she signed out and back in.

**Verification:** the HR share opens and `welcome.txt` reads "Welcome to the HR share".

![Access restored](../screenshots/s5-access-restored.png)

**Root cause:** She was not in `GG-HR`. Share permissions are granted to the group, not to individuals.

**Prevention / notes:** Group membership is only read at logon, so the fix does nothing until the user signs out and back in. That is the classic trap with this ticket.
