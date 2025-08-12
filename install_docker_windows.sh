# check winserver info
systeminfo
# shows OS name, version, and other details
Get-ComputerInfo | Select-Object CsName, WindowsProductName, WindowsVersion, OsHardwareAbstractionLayer

# check CPU info
Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors, MaxClockSpeed
# Name → CPU model
# NumberOfCores → Physical cores
# NumberOfLogicalProcessors → Threads (logical CPUs)
# MaxClockSpeed → in MHz

# check RAM info
Get-CimInstance Win32_ComputerSystem | Select-Object TotalPhysicalMemory
Get-CimInstance Win32_PhysicalMemory | Select-Object Manufacturer, Capacity, Speed
Get-CimInstance Win32_ComputerSystem | Select-Object @{Name='TotalPhysicalMemory(GB)';Expression={[math]::Round($_.TotalPhysicalMemory / 1GB, 2)}}
Get-CimInstance Win32_OperatingSystem | 
Select-Object @{Name='FreePhysicalMemory(MB)';Expression={[math]::Round($_.FreePhysicalMemory / 1024, 2)}},
              @{Name='FreePhysicalMemory(GB)';Expression={[math]::Round($_.FreePhysicalMemory / 1MB, 2)}}

# check disk info
Get-PSDrive -PSProvider 'FileSystem' # shows drive letters, used/free space in bytes
Get-CimInstance Win32_DiskDrive | Select-Object DeviceID, Model, Size # detailed disk model & size
Get-CimInstance Win32_LogicalDisk | Select-Object DeviceID, VolumeName, Size, FreeSpace # volume usage
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | 
Select-Object DeviceID, VolumeName, 
              @{Name='FreeSpace(GB)';Expression={[math]::Round($_.FreeSpace / 1GB, 2)}},
              @{Name='Size(GB)';Expression={[math]::Round($_.Size / 1GB, 2)}}

# check network configuration
Get-NetIPAddress # shows all IP addresses configured on the machine
Get-NetIPConfiguration # detail including MAC, gateway, DNS, etc.

# check Hyper-V is enabled
Get-WindowsFeature -Name Hyper-V
# enable Hyper-V
Install-WindowsFeature -Name Hyper-V -IncludeManagementTools -Restart

# check if running as Administrator
([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

# install command
Install-Module -Name DockerMsftProvider -Repository PSGallery -Force
Install-Package -Name docker -ProviderName DockerMsftProvider
Restart-Computer
