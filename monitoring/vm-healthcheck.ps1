Write-Host "===== VM HEALTH CHECK ====="

Get-WmiObject win32_processor | Select LoadPercentage

Get-WmiObject Win32_OperatingSystem | Select FreePhysicalMemory,TotalVisibleMemorySize

Get-WmiObject Win32_LogicalDisk | Select DeviceID,FreeSpace,Size