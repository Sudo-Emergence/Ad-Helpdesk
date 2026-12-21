# Ticket 3: New hire onboarding

| | |
|---|---|
| **User** | Jason Todd (Sales), `jtodd` |
| **Priority** | Medium |
| **Time taken** | 3 min 35 s |

**Request:** New Sales starter needs a network account and the right access.

**Steps**
1. Created the account in the **Sales OU** in Active Directory Users and Computers.
   ![Sales OU](../screenshots/s3-aduc-sales-ou.png)
2. Set a temporary password with "User must change password at next logon".
3. Added the user to `GG-Sales`.
4. Signed in as the new user and checked access.

**Verification**
- Control Panel and Settings blocked by the Sales policy:
  ![Control Panel blocked](../screenshots/s3-control-panel-blocked.png)
- Sales share opens:
  ![Sales share](../screenshots/s3-sales-share-allowed.png)
- HR share denied:
  ![HR denied](../screenshots/s3-hr-denied.png)

**Notes:** Two separate things control access. The **OU** decides which GPOs apply (the Control Panel block) and the **group** decides share permissions. If a check fails, work out which of the two is wrong. See [`checklists/onboarding.md`](../checklists/onboarding.md).
