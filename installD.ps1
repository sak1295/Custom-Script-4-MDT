# Récupérer le modèle de l'ordinateur
$ComputerModel = (Get-WmiObject -Class Win32_ComputerSystem).Model
$MDTNetworkPath = "\\WIN-1FVVDE6707T\DeploymentShare$"
$DriverSource = "$MDTNetworkPath\Drivers\$ComputerModel"

# Copier les pilotes dans un répertoire temporaire
$TempDest = "X:\Drivers"
New-Item -Path $TempDest -ItemType Directory -Force | Out-Null
Copy-Item -Path $DriverSource -Destination $TempDest -Recurse -Force

# Définir le chemin du fichier WIM
$WimFile = "Z:\DeploymentShare\OperatingSystems\Windows10.wim"  # À modifier si nécessaire
$MountDir = "C:\Mount"

# Monter l’image WIM, ajouter les pilotes, puis démonter
Dism /Mount-Image /ImageFile:$WimFile /Index:1 /MountDir:$MountDir
Dism /Image:$MountDir /Add-Driver /Driver:$TempDest /Recurse
Dism /Unmount-Image /MountDir:$MountDir /Commit
