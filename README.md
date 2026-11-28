# Active Directory Lab (Windows Server 2022)

Hands-on study project built in an isolated lab environment. No production data or systems were used.

## Environment

- Windows Server 2022 Standard (evaluation) as a domain controller
- Forest and domain: `lab.local` (AD DS with integrated DNS)
- Network: Host-only (`192.168.56.10`)
- Remote access over RDP

## What was done

- Promoted an AD DS forest and checked that the core services (ADWS, DNS, Netlogon) were running
- Created OUs under `DC=lab,DC=local`: Utilizadores, Computadores and Quarentena
- Created test accounts: one active (`asilva`) and one disabled (`tinativa`)
- Audited accounts inactive for more than 90 days with PowerShell and exported the results to CSV

## Audit script

[scripts/Get-InactiveAccounts.ps1](scripts/Get-InactiveAccounts.ps1) lists user accounts inactive for a given number of days and exports them to CSV. It only reads from the directory and does not change any account.

## Findings

The inactivity report also listed built-in accounts such as `Guest` and `krbtgt`. These are not forgotten accounts, so a real audit should filter or flag them instead of treating them as clean-up candidates.

## Next step

Automate moving inactive accounts to the Quarantine OU, with action logging.
