---
title: Windows Firewall Profiles on EC2
description: Disabling the Windows firewall profiles and forcing the network category to Private on AWS Windows instances
date: 2025-05-01T10:17:40+10:00
tags:
  - Windows
  - AWS
  - PowerShell
  - SSM
  - RDP
---
Notes from a batch of Windows instances where the firewall profiles needed to be switched off, so that RDP and SSM would work.

| Host | OS   | Config             |
| ---- | ---- | ------------------ |
| 001  | 2019 | Profile disabled   |
| 002  | 2022 | Profile disabled   |
| 003  | 2019 | Fresh from the AMI |
| 004  | 2022 | Fresh from the AMI |

Check the state of the profiles:

```powershell
Get-NetFirewallProfile -Profile Domain,Public,Private -PolicyStore ActiveStore | Select-Object Name,Enabled
```

## Policy stores

`-PolicyStore` specifies the policy store from which to retrieve the rules to be modified. A policy store is a container for firewall and IPsec policy. The acceptable values are:

- **PersistentStore**: sometimes called static rules, this store contains the persistent policy for the local computer. This policy is not from GPOs, and has been created manually or programmatically (during application installation) on the computer. Rules created in this store are attached to the ActiveStore and activated on the computer immediately.
- **ActiveStore**: contains the currently active policy, which is the sum of all policy stores that apply to the computer. This is the resultant set of policy (RSOP) for the local computer: the sum of all GPOs that apply to the computer, and the local stores (the PersistentStore, the static Windows service hardening (WSH), and the configurable WSH).
- **RSOP**: a read-only store containing the sum of all GPOs applied to the local computer.
- **SystemDefaults**: a read-only store containing the default state of firewall rules that ship with Windows Server 2012.
- **StaticServiceStore**: a read-only store containing all the service restrictions that ship with Windows Server 2012. Optional and product-dependent features are considered part of Windows Server 2012 for the purposes of WFAS.
- **ConfigurableServiceStore**: a read-write store containing all the service restrictions that are added for third-party services. In addition, network isolation rules that are created for Windows Store application containers will appear in this policy store.

GPOs are also policy stores. Computer GPOs can be specified with `-PolicyStore hostname` (e.g. `-PolicyStore localhost`), and Active Directory GPOs with `-PolicyStore domain.fqdn.com\GPO_Friendly_Name` (e.g. `-PolicyStore corp.contoso.com\FirewallPolicy`). Active Directory GPOs can be created using the `New-GPO` cmdlet or the Group Policy Management Console.

The default value is PersistentStore. The `Set-NetFirewallRule` cmdlet cannot be used to add an object to a policy store. An object can only be added to a policy store at creation time with the `Copy-NetFirewallRule` or `New-NetFirewallRule` cmdlets.

## Resolution

1. Set the profiles in the computer's own policy store, which is named after the machine's hostname:

   ```powershell
   Set-NetFirewallProfile -Profile Domain,Public,Private -PolicyStore $hostname -Enabled False
   ```

2. Set any non-Private network connection profiles to Private:

   ```powershell
   Get-NetConnectionProfile |
     Where { $_.NetworkCategory -ne 'Private' } |
     ForEach {
       $_
       $_ | Set-NetConnectionProfile -NetworkCategory Private -Confirm
     }
   ```

3. Reboot.
