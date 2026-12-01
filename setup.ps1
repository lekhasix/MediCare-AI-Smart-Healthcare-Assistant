# ================================================================
# MediCare AI – Server Setup Script
# Run this once to install Node.js and server dependencies.
# ================================================================

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  MediCare AI – Setup Script" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# ── 1. Check if node is already installed ─────────────────────
$nodePath = $null
$candidates = @(
    "C:\Program Files\nodejs\node.exe",
    "C:\Program Files (x86)\nodejs\node.exe",
    "$env:APPDATA\nvm\current\node.exe"
)
foreach ($c in $candidates) {
    if (Test-Path $c) { $nodePath = $c; break }
}

if (-not $nodePath) {
    # Try PATH
    try {
        $found = (Get-Command node -ErrorAction Stop).Source
        $nodePath = $found
    } catch {}
}

if ($nodePath) {
    Write-Host "✅ Node.js found at: $nodePath" -ForegroundColor Green
    & $nodePath --version
} else {
    Write-Host "⚠️  Node.js not found. Downloading installer..." -ForegroundColor Yellow
    $installer = "$env:TEMP\node-installer.msi"
    $nodeUrl = "https://nodejs.org/dist/v20.11.1/node-v20.11.1-x64.msi"
    Write-Host "   Downloading from: $nodeUrl"
    Invoke-WebRequest -Uri $nodeUrl -OutFile $installer -UseBasicParsing
    Write-Host "   Installing Node.js (this may take a minute)..."
    Start-Process msiexec.exe -ArgumentList "/i `"$installer`" /qn" -Wait
    $env:PATH += ";C:\Program Files\nodejs"
    Write-Host "✅ Node.js installed!" -ForegroundColor Green
}

# ── 2. Find npm ───────────────────────────────────────────────
$npmPath = $null
$npmCandidates = @(
    "C:\Program Files\nodejs\npm.cmd",
    "C:\Program Files (x86)\nodejs\npm.cmd"
)
foreach ($c in $npmCandidates) {
    if (Test-Path $c) { $npmPath = $c; break }
}
if (-not $npmPath) {
    try { $npmPath = (Get-Command npm -ErrorAction Stop).Source } catch {}
}
if (-not $npmPath) { $npmPath = "npm" }

Write-Host ""
Write-Host "📦 Installing server dependencies..." -ForegroundColor Cyan
Set-Location "$PSScriptRoot\server"
& $npmPath install
Write-Host ""
Write-Host "✅ Dependencies installed!" -ForegroundColor Green

# ── 3. Done ────────────────────────────────────────────────────
Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  Setup complete! Start the server with:"   -ForegroundColor Green
Write-Host "  cd server && node index.js"               -ForegroundColor White
Write-Host "  Then open: http://localhost:4000"         -ForegroundColor White
Write-Host "============================================" -ForegroundColor Green
Write-Host ""
