
# Phase 1 – Active Directory & DNS Deployment

## Objective

Deploy and configure the first Windows Server 2022
Domain Controller to establish the identity and DNS
foundation of an enterprise infrastructure.

## Infrastructure Configuration

| Parameter | Configuration |
|---|---|
| Virtualization | Oracle VirtualBox |
| Operating System | Windows Server 2022 |
| Hostname | BER-DC01 |
| Domain Name | ad.jktech.test |
| NetBIOS Name | JKTECH |
| Network Mode | NAT Network |
| IPv4 Address | 10.77.10.10 |
| Subnet Mask | 255.255.255.0 |
| Default Gateway | 10.77.10.1 |
| DNS Server | 10.77.10.10 |

## Implementation

- Configured the VirtualBox NAT Network.
- Configured server hostname and static IP address.
- Installed Active Directory Domain Services.
- Created a new Active Directory forest.
- Promoted the server to a Domain Controller.
- Configured Active Directory-integrated DNS.

## PowerShell Automation

- [AD DS Deployment Script](scripts/01-Deploy-ADDS.ps1)
- [AD DS Validation Script](scripts/02-Validate-ADDS.ps1)

## Implementation Evidence

| Screenshot | Description |
|---|---|
| [Network Configuration](screenshots/01-network.png) | Static IP and DNS settings |
| [Active Directory](screenshots/02-active-directory.png) | Domain and Domain Controller |
| [DNS Configuration](screenshots/03-dns.png) | AD-integrated DNS zones |
| [Validation](screenshots/04-validation.png) | Domain Controller diagnostics |

## Skills Demonstrated

- Windows Server Administration
- Active Directory Domain Services
- DNS Configuration
- IPv4 Network Configuration
- PowerShell Automation
- Infrastructure Troubleshooting

## Status

Domain Controller deployed. Technical validation pending.
