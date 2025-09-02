$desktop = [Environment]::GetFolderPath("Desktop")
$dumpFolder = Join-Path $desktop "livekerneldump"
if (!(Test-Path $dumpFolder)) { New-Item -Path $dumpFolder -ItemType Directory | Out-Null }
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$dumpFile = Join-Path $dumpFolder "LiveKernelDump_$timestamp.dmp"
Invoke-CimMethod -Namespace root\wmi -ClassName MS_SystemInformation -MethodName GenerateKernelDump -Arguments @{ DumpFile = $dumpFile }
