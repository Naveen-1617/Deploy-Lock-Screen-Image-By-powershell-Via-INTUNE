<#
.SYNOPSIS
    Detection Script – Lock Screen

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

# ==============================
# User Input Section
# ==============================

$LockScreenFileName = "LockScreen_v1.jpg"

# ==============================


$BasePath           = "C:\ProgramData\CompanyBranding"
$LockScreenPath     = Join-Path $BasePath $LockScreenFileName
$LogFile            = "$BasePath\LockScreen.log"

$LSRegPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization"

# ==============================
# Logging Function
# ==============================
function Write-Log {
    param ([string]$Message, [string]$Level = "INFO")
    $Time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -Path $LogFile -Value "$Time [$Level] Detection_Script:- $Message"
}

# ==============================
# Start Detection
# ==============================
try {
    if (!(Test-Path $BasePath)) {
        New-Item -Path $BasePath -ItemType Directory -Force | Out-Null
    }

    Write-Log "Detection started"

    # 1. Check lock screen file
    if (!(Test-Path $LockScreenPath)) {
        Write-Log "Lock screen file not found" "ERROR"
        Write-Log "Detection stopped"
        exit 1
    }
    Write-Log "Lock screen file exists"

    # 2. Check registry path
    if (!(Test-Path $LSRegPath)) {
        Write-Log "Lock screen registry path not found" "ERROR"
        Write-Log "Detection stopped"
        exit 1
    }
    Write-Log "Lock screen registry path exists"

    # 3. Validate LockScreenImage
    $RegImage = (Get-ItemProperty -Path $LSRegPath -Name LockScreenImage -ErrorAction Stop).LockScreenImage
    if ($RegImage -ne $LockScreenPath) {
        Write-Log "Lock screen path mismatch. Expected: $LockScreenPath, Found: $RegImage" "ERROR"
        Write-Log "Detection stopped"
        exit 1
    }
    Write-Log "LockScreenImage path matches"

    # 4. Validate NoChangingLockScreen
    $NoChange = (Get-ItemProperty -Path $LSRegPath -Name NoChangingLockScreen -ErrorAction Stop).NoChangingLockScreen
    if ($NoChange -ne 1) {
        Write-Log "NoChangingLockScreen not enforced" "ERROR"
        Write-Log "Detection stopped"
        exit 1
    }
    Write-Log "NoChangingLockScreen enforced"

    Write-Log "Lock screen is correctly applied"
    Write-Log "Detection stopped"
    exit 0
}
catch {
    Write-Log "Detection error: $($_.Exception.Message)" "ERROR"
    Write-Log "Detection stopped"
    exit 1
}
