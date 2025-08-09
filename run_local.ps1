# Run local server and open browser
$ErrorActionPreference = "SilentlyContinue"

# Use script directory as project root
$project = $PSScriptRoot
if (-not $project) { $project = (Get-Location).Path }

# Ensure Node.js is in PATH
$env:PATH += ";C:\Program Files\nodejs"

# Start Next.js dev server in separate process
Start-Process -FilePath "C:\Program Files\nodejs\npm.cmd" -ArgumentList "run","dev" -WorkingDirectory $project -WindowStyle Normal

# Wait until http://localhost:3000 responds (max ~60s)
$maxTries = 60
for ($i = 0; $i -lt $maxTries; $i++) {
  try {
    $resp = Invoke-WebRequest -UseBasicParsing -TimeoutSec 1 "http://localhost:3000"
    if ($resp.StatusCode -ge 200) { break }
  } catch {}
  Start-Sleep -Seconds 1
}

# Open default browser
Start-Process "http://localhost:3000"
