
try {
    # Use the WScript.Shell COM object to handle shortcut creation
    $WScriptShell = New-Object -ComObject WScript.Shell
    $Shortcut = $WScriptShell.CreateShortcut("$HOME\Desktop\This PC.lnk")
    $Shortcut.TargetPath = "$env:SystemRoot\explorer.exe"
    $Shortcut.Arguments = "shell:MyComputerFolder"
    $Shortcut.IconLocation = "$env:SystemRoot\System32\imageres.dll,104"
    $Shortcut.Save()
    Write-Host "SUCCESS: Shortcut created on the Desktop."
} catch {
   Write-Error "ERROR: Could not create shortcut. $($_.Exception.Message)"
   exit 1
}
