<CodeBlock language="powershell" editable>
# Phase 1 - Domain Controller Validation

Verify network configuration
ipconfig /all
Verify Active Directory domain
Get-ADDomain |
Select-Object DNSRoot, NetBIOSName, DomainMode
Verify Active Directory forest
Get-ADForest |
Select-Object RootDomain, ForestMode
Verify Domain Controller
Get-ADDomainController -Filter * |
Select-Object HostName, IPv4Address
Verify AD DS and DNS services
Get-Service NTDS, DNS, Netlogon
Verify SYSVOL and NETLOGON shares
Get-SmbShare -Name SYSVOL, NETLOGON
Verify DNS service records
Resolve-DnsName     -Name "_ldap._tcp.dc._msdcs.ad.jktech.test"
-Type SRV
Domain Controller diagnostics
dcdiag /test:dns
</CodeBlock>
