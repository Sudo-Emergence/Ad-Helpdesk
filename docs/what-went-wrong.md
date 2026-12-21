# What went wrong (and how I fixed it)

1. **Setup failed with "Windows cannot find the Microsoft Software License Terms".**
   Cause: VirtualBox's *unattended installation* was ticked. Fix: recreated the VM with it turned off.
   ![Setup error](../screenshots/00-setup-license-error.png)
2. **The VM sat on a black screen for almost an hour during setup.**
   Fix: checked the VM was still alive in Task Manager, freed host memory, reset the VM, and setup carried on.
3. **Copy and paste did not work between my PC and the VM.**
   Fix: installed VirtualBox Guest Additions and turned on the shared clipboard.
4. **Multi-line PowerShell got mangled when pasted into the console.**
   Fix: rewrote commands as single lines separated by semicolons.
   ![Broken command](../screenshots/07-ou-command-error.png)
5. **The share-creation script failed with a parser error.** `"CORP\GG-$dept:(OI)(CI)M"` makes PowerShell read `$dept:` as a drive-qualified variable. Fix: `${dept}`.
   ![Parser error](../screenshots/09-share-parser-error.png)
6. **A password reset did not force a change at login.** The `ChangePasswordAtLogon` command had been typed but never run. Fix: checked `PasswordLastSet`, ran the command, re-tested. Lesson: verify the fix.
7. **I forgot a test user's password.** Fix: reset it from the admin account with `Set-ADAccountPassword` (the same workflow as a real forgotten-password ticket).
