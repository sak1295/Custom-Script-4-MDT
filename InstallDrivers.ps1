$ListComputer = Get-WmiObject -Classname Win32_ComputerSystem
$ComputerModel = $ListComputer.Model
$MDTNetworkPath = "\\WIN-1FVVDE6707T\DeploymentShare$"
$DriverSource = "$MDTNetworkPath\Drivers\$ComputerModel"


$TempDest = "X:\Drivers"
New-Item -Path $TempDest -ItemType Directory -Force
Copy-Item -Path $DriverSource -Destination $TempDest -Recurse -Force

# Trouver la partition qui sera C: après installation (volume formaté NTFS le plus grand)
$targetVolume = Get-WmiObject -Class Win32_Volume | Where-Object { $_.FileSystem -eq "NTFS" } | Sort-Object -Property Capacity -Descending | Select-Object -First 1
$targetDrive = $targetVolume.DriveLetter

Dism /Image:$targetDrive\ /Add-Driver /Driver:$TempDest /Recurse