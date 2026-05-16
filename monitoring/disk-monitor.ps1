Write-Host "===== DISK MONITORING ====="

Get-WmiObject Win32_LogicalDisk | Select DeviceID,
@{Name="FreeSpaceGB";Expression={[math]::Round($_.FreeSpace/1GB,2)}},
@{Name="TotalSizeGB";Expression={[math]::Round($_.Size/1GB,2)}}

Write-Host "`nDisk Health Check Completed"