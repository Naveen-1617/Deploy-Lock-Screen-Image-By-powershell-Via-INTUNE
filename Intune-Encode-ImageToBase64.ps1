<#
.SYNOPSIS
    Intune-Encode-ImageToBase64
    
.NOTES
 Version:         1.1
 Author:          Chander Mani Pandey
 Creation Date:   10 Feb 2026

 Find the author on:  
 
 YouTube:         https://www.youtube.com/@chandermanipandey8763  
 Twitter:         https://twitter.com/Mani_CMPandey  
 LinkedIn:        https://www.linkedin.com/in/chandermanipandey  
 BlueSky:         https://bsky.app/profile/chandermanipandey.bsky.social
 GitHub:          https://github.com/ChanderManiPandey2022
#>

<# 
========================================
 User Input Section
========================================
#>

$SourceImagePath = "C:\Users\CM\Downloads\Wallpaper and Lockscreen\LockScreen\Lockscreen_v1.png"
$OutputTextPath  = "C:\Users\CM\Downloads\Wallpaper and Lockscreen\LockScreen\Lockscreen_v1.txt"

<# 
========================================
 Helper Function
========================================
#>

# This helper function will encode a file into a Base64 string
function Encode-FileToBase64 {
    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [string]$FileName
    )

    if (Test-Path $FileName) {
        $Bytes        = [System.IO.File]::ReadAllBytes($FileName)
        $Base64String = [System.Convert]::ToBase64String($Bytes)
        return $Base64String
    }

    throw "File not found: $FileName"
}

<# 
========================================
 Main Logic
========================================
#>

$Base64String = Encode-FileToBase64 -FileName $SourceImagePath
$Base64String | Out-File -FilePath $OutputTextPath -Encoding UTF8

Write-Host "Base64 encoding completed successfully."
Write-Host "Output file: $OutputTextPath"
