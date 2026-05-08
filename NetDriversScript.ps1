$ListComputer = Get-WmiObject -Classname Win32_ComputerSystem


New-Item -Path "C:\Drivers\Network_Drivers" -ItemType Directory
#mkdir C:\Drivers
Copy-Item -Path "\\WIN-1FVVDE6707T\DeploymentShare$\Network_Drivers\$($ListComputer.Model)" -Destination "C:\Drivers\Network_Drivers" -Recurse

Get-ChildItem "C:\Drivers" -Recurse -Filter "*.inf" | 
ForEach-Object { PNPUtil.exe /add-driver $_.FullName /install }