<# build.ps1 : Build ACE_Limiter.ps1 into ACE_Limiter.exe (for ps2exe 1.0.17) #>

param(
    [string]$Source = ".\ACE_Limiter.ps1",
    [string]$Output = ".\ACE_Limiter.exe",
    [string]$Icon   = ".\ace.ico",
    [switch]$Console
)

function Info([string]$msg) { Write-Host "[*] $msg" -ForegroundColor Cyan }
function Ok([string]$msg)   { Write-Host "[OK] $msg" -ForegroundColor Green }
function Warn([string]$msg) { Write-Host "[!] $msg" -ForegroundColor Yellow }
function Err([string]$msg)  { Write-Host "[X] $msg" -ForegroundColor Red }

if (-not (Test-Path $Source)) { Err "Source not found: $Source"; exit 1 }

$ps2exeCmd    = Get-Command Invoke-ps2exe -ErrorAction SilentlyContinue
$ps2exeScript = Get-ChildItem -Recurse -Filter ps2exe.ps1 -ErrorAction SilentlyContinue | Select-Object -First 1

if (-not $ps2exeCmd -and -not $ps2exeScript) {
    Info "PS2EXE not found. Trying to install (online). If offline, place ps2exe.ps1 in this folder."
    try {
        Set-ExecutionPolicy -Scope Process Bypass -Force
        Install-Module ps2exe -Scope CurrentUser -Force -AllowClobber -ErrorAction Stop
        $ps2exeCmd = Get-Command Invoke-ps2exe -ErrorAction SilentlyContinue
        Ok "PS2EXE module installed"
    } catch {
        Warn "Online install failed: $($_.Exception.Message)"
        Err  "Please download ps2exe.ps1 into the current directory and run this script again."
        exit 1
    }
}

$hasIcon   = Test-Path $Icon
$noConsole = (-not $Console.IsPresent)

Info "Building -> $Output"

if ($ps2exeCmd) {
    $param = @{
        inputFile    = $Source
        outputFile   = $Output
        x64          = $true
        noConsole    = $noConsole
        noConfigFile = $true
        title        = "ACE Limiter v3.0"
        product      = "ACE Limiter"
        description  = "Anti-IO throttling helper for ACE processes"
        version      = "3.0.0.0"
        company      = "zdx"
        copyright    = "(c) zdx"
    }
    if ($hasIcon) { $param.iconFile = $Icon }
    Invoke-ps2exe @param
}
elseif ($ps2exeScript) {
    $args = @(
        "-inputFile",  $Source,
        "-outputFile", $Output,
        "-x64",
        "-noConfigFile"
    )
    if ($noConsole) { $args += "-noConsole" }
    if ($hasIcon)   { $args += @("-iconFile", $Icon) }
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File $ps2exeScript.FullName @args
}

if (Test-Path $Output) {
    Ok ("Build finished: " + (Resolve-Path $Output))
} else {
    Err "Build failed. See messages above."
    exit 1
}

Write-Host ""
Write-Host "Note: The EXE will request admin privileges on start (as implemented in your script)."
