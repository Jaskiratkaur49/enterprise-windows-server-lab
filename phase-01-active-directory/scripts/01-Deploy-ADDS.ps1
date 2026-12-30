
# Phase 1 - Active Directory Deployment
# Windows Server 2022
# Run as Administrator on a new lab server

#Requires -RunAsAdministrator

$ErrorActionPreference = "Stop"

# Prevent deployment on an existing domain member
if ((Get-CimInstance Win32_ComputerSystem).PartOfDomain) {
    throw "Server is already domain-joined."
}

# Install Active Directory Domain Services
Install-WindowsFeature `
    -Name AD-Domain-Services `
    -IncludeManagementTools

# Create Active Directory Forest and install DNS
Install-ADDSForest `
    -DomainName "ad.jktech.test" `
    -DomainNetbiosName "JKTECH" `
    -InstallDNS
