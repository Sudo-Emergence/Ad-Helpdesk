# Ticket 1: Locked-out account

| | |
|---|---|
| **User** | Aisha Khan (HR), `akhan` |
| **Priority** | Medium |
| **Time taken** | [add: from the Event ID 4740 lockout time to the 4767 unlock time] |

**Symptom:** Sign-in refused with "The referenced account is currently locked out and may not be logged on to."

![Lockout message](../screenshots/s1-lockout-message.png)

**Steps**
1. Listed locked accounts and found `akhan`:
   ```powershell
   Search-ADAccount -LockedOut | Select Name, SamAccountName
   ```
   ![Locked account found](../screenshots/s1-find-locked.png)
2. Checked the Security log for event ID 4740 (user account locked out), logged at 09:24:17.
   ![Event 4740](../screenshots/s1-event-4740.png)
3. Unlocked the account:
   ```powershell
   Unlock-ADAccount -Identity akhan
   ```
   ![Unlocked](../screenshots/s1-unlock.png)

**Root cause:** Five failed password attempts triggered the account lockout policy (threshold 5, set in the Default Domain Policy).

**Fix:** `Unlock-ADAccount -Identity akhan`

**Verification:** `Search-ADAccount -LockedOut` returned nothing and the user could sign in.

**Prevention / notes:** Check for old saved passwords on phones or mapped drives that keep retrying. In a real environment, verify the caller's identity (employee ID, manager approval or a callback to a known number) before unlocking.
