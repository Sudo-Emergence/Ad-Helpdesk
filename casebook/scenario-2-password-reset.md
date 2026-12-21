# Ticket 2: Forgotten password

| | |
|---|---|
| **User** | Aisha Khan (HR), `akhan` |
| **Priority** | Low |
| **Time taken** | 2 min 29 s |

**Symptom:** User cannot remember their password.

**Steps**
1. Verified the caller before touching the account (employee ID plus a callback to the number on file).
2. Reset the password and set the change-at-next-logon flag:
   ```powershell
   $new = ConvertTo-SecureString "<temporary password>" -AsPlainText -Force
   Set-ADAccountPassword -Identity akhan -Reset -NewPassword $new
   Set-ADUser -Identity akhan -ChangePasswordAtLogon $true
   ```
   ![Reset commands](../screenshots/s2-reset-commands.png)
3. Signed in as the user to test.

**The catch:** the first test did **not** force a password change. The last command had been typed but never run. I checked with `Get-ADUser akhan -Properties PasswordLastSet`, ran the missing command, and re-tested.

![Verify and fix](../screenshots/s2-verify-and-fix.png)

**Root cause:** Forgotten password.

**Fix:** Temporary password issued; the user must set a new one at first login.

**Verification:** The sign-in screen showed "The user's password must be changed before signing in."

![Forced change](../screenshots/s2-forced-change.png)

**Prevention / notes:** Self-service password reset and a password manager. Always verify a fix instead of assuming it worked.
