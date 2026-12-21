# Active Directory Help Desk Lab

*[Your name] · Home lab · December 2026*

I built a small company network from scratch on a single Windows Server 2022 virtual machine: a domain controller running Active Directory and DNS, 20 users across three departments, group-based file share permissions and three Group Policy Objects. I then worked five realistic help desk tickets (account lockout, password reset, new hire, leaver, shared folder access) and documented each one.

> **Honest scope note:** this is a single-VM lab. Ordinary users signed in to the domain controller so I could test policies and permissions without a second machine. A real company would never allow that.

## Architecture

```mermaid
flowchart TB
    subgraph HOST["Windows host with Oracle VirtualBox (NAT)"]
        subgraph DC["DC01: Windows Server 2022 (VM named DC02 in VirtualBox), 10.0.2.15"]
            AD["Active Directory Domain Services<br/>domain: corp.local"]
            DNS["DNS"]
            GPO["Group Policy"]
            SH["SMB shares: HR, Sales, IT"]
        end
    end
    AD --- DNS
    AD --- GPO
    AD --- SH
```

## Environment

- Hypervisor: Oracle VirtualBox
- OS: Windows Server 2022 Standard Evaluation (Desktop Experience)
- Resources: 3 GB RAM, 2 vCPUs, 30 GB dynamically allocated disk
- Domain: `corp.local`
- Network: NAT adapter, static IP 10.0.2.15/24, DNS pointing at itself
- Roles: AD DS, DNS, Group Policy Management

## What I built

```
corp.local
├── CorpUsers
│   ├── IT      (7 users)   -> GG-IT
│   ├── HR      (6 users)   -> GG-HR
│   └── Sales   (7 users)   -> GG-Sales
├── Groups      (GG-IT, GG-HR, GG-Sales)
├── Workstations
└── Disabled    (leavers)
```

- **20 users** created in bulk with a PowerShell script reading a CSV. Username is first initial + surname, with a forced password change at first logon.
- **Three SMB shares** (HR, Sales, IT). Permissions go to groups, not individuals, and inherited permissions are removed (least privilege).
- **GPO 1, Default Domain Policy:** minimum password length 10, complexity on, lockout after 5 attempts, 15-minute lockout duration and reset counter.
- **GPO 2, HR - Map H Drive:** maps `H:` to the HR share for the HR OU.
- **GPO 3, Sales - Restrict Control Panel:** blocks Control Panel and Settings for the Sales OU.
- **Lab-only setting:** Domain Users allowed to log on locally to the DC (never do this in production).

## Verification

![AD services running](screenshots/04-ad-services-running.png)

- HR user: opens the HR share, gets the `H:` drive, denied on Sales.
- Sales user: opens the Sales share, Control Panel blocked, denied on HR.
- `gpresult /r` confirmed the right GPO applied to each user.

![gpresult HR](screenshots/18-gpresult-hr.png)
![gpresult Sales](screenshots/20-gpresult-sales.png)

## Help desk casebook

| # | Ticket | Root cause | Time |
|---|---|---|---|
| 1 | [Locked-out account](casebook/scenario-1-lockout.md) | 5 failed attempts hit the lockout policy | [add] |
| 2 | [Forgotten password](casebook/scenario-2-password-reset.md) | Forgotten password (plus a missed force-change flag) | [add] |
| 3 | [New hire onboarding](casebook/scenario-3-onboarding.md) | Planned request | [add] |
| 4 | [Employee leaves](casebook/scenario-4-offboarding.md) | Planned request | 2 min 35 s |
| 5 | [Can't open the shared folder](casebook/scenario-5-share-access.md) | User missing from the HR security group | about 4 min |

Checklists: [onboarding](checklists/onboarding.md) · [offboarding](checklists/offboarding.md)

![Event 4740](screenshots/s1-event-4740.png)

## What went wrong

Install errors, a hung VM, a PowerShell parser bug and a reset that did not force a password change. Full write-up in [docs/what-went-wrong.md](docs/what-went-wrong.md).

## Skills demonstrated

Active Directory Domain Services · Windows Server 2022 · DNS · Group Policy · OUs and security groups · NTFS and SMB share permissions · least privilege · PowerShell scripting · bulk user provisioning · account lockout and password reset · user onboarding and offboarding · Event Viewer (event 4740) · troubleshooting and root cause analysis · technical documentation · VirtualBox · Git and GitHub

## Limitations

- Single VM: the domain controller was also the test machine
- No client PC, no DHCP, no domain join
- All users and passwords are fake lab data

## Next steps

- Wrap the offboarding commands in a `Leavers` PowerShell script
- Add a Windows client, install DHCP and join it to `corp.local`
- Add a Finance department with its own OU, group, share and GPO

## Repo layout

```
ad-helpdesklab/
├── README.md
├── casebook/       five ticket write-ups
├── checklists/     onboarding and offboarding
├── docs/           what went wrong
├── scripts/        PowerShell and users.csv (fake names)
├── screenshots/    evidence (see naming guide inside)
└── diagrams/
```

Scripts: [OUs and groups](scripts/Create-OUs-and-Groups.ps1) · [bulk users](scripts/New-LabUsers.ps1) · [shares](scripts/Create-Shares.ps1) · [command cheat sheet](scripts/helpdesk-commands.md)
