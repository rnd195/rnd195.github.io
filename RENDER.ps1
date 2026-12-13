# Simple check if we are in the right folder because exiftool is next
if (-Not (Test-Path "_quarto.yml"))
{
	Write-Host "I am in the wrong folder. Exiting in 5 seconds."
	Start-Sleep -Seconds 5
	Exit
}

Write-Host "---------------------------------"
Write-Host ">>>      REMOVE METADATA      <<<"
Write-Host "---------------------------------"
exiftool -recurse -all= posts/
exiftool -recurse -all= img/
exiftool -recurse -all= tools/

Write-Host "---------------------------------"
Write-Host ">>>           BUILD           <<<"
Write-Host "---------------------------------"
quarto render

Write-Host "---------------------------------"
Write-Host ">>>          CLEANUP          <<<"
Write-Host "---------------------------------"
python .\CLEANUP.py

Write-Host "---------------------------------"
Write-Host ">>>       TOP 15 FILES        <<<"
Write-Host "---------------------------------"
Get-ChildItem -Path "." -Recurse  -File | 
    Sort-Object -Property Length -Descending | 
    Select-Object -First 15 | 
    Format-Table LastWriteTime, Name, @{Name = "Size (MB)"; Expression = { $_.Length / 1MB } }

Write-Host "---------------------------------"
Write-Host "---------------------------------"
Read-Host ">>> DONE! Press Enter to continue" | Out-Null
