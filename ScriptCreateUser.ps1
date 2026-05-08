# Créer l'utilisateur standard
New-LocalUser -Name "User" -Password (ConvertTo-SecureString "#######" -AsPlainText -Force)

# Ajouter l'utilisateur au groupe Users natif de Windows
Add-LocalGroupMember -Group "Users" -Member "User"

# Configurer la connexion automatique pour cet utilisateur au premier démarrage
$RegPath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon"
Set-ItemProperty -Path $RegPath -Name "AutoAdminLogon" -Value "1"
Set-ItemProperty -Path $RegPath -Name "DefaultUserName" -Value "User"
Set-ItemProperty -Path $RegPath -Name "DefaultPassword" -Value "#######"
Set-ItemProperty -Path $RegPath -Name "AutoLogonCount" -Value "1"