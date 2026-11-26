# Rebuilds the web app into deploy/ (the folder Vercel serves, no build on Vercel).
# After running: git add -A; git commit -m "Update web"; git push  -> Vercel redeploys.
$ErrorActionPreference = 'Continue'
Set-Location $PSScriptRoot
flutter pub get
flutter build web --release
if ($LASTEXITCODE -ne 0) { throw 'flutter build web failed' }
if (Test-Path deploy) { Remove-Item deploy -Recurse -Force }
Copy-Item build\web deploy -Recurse
