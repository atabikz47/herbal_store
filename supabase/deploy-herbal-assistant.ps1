$ErrorActionPreference = 'Stop'

$projectRef = 'lwpgbezayqujjdprppii'
$projectRoot = Split-Path -Parent $PSScriptRoot
$rateLimitSql = Join-Path $PSScriptRoot '03_ai_rate_limit.sql'
$nodeDirectory = 'C:\Program Files\nodejs'
$temporaryEnvFile = $null
$accessToken = $null
$groqApiKey = $null

function Read-HiddenValue {
  param([Parameter(Mandatory = $true)][string]$Prompt)

  $secureValue = Read-Host -Prompt $Prompt -AsSecureString
  if ($secureValue.Length -eq 0) {
    throw 'A required value was not provided.'
  }

  $pointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secureValue)
  try {
    return [Runtime.InteropServices.Marshal]::PtrToStringBSTR($pointer)
  }
  finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($pointer)
    $secureValue.Dispose()
  }
}

function Invoke-SupabaseCli {
  param([Parameter(ValueFromRemainingArguments = $true)][string[]]$Arguments)

  & npx.cmd --yes supabase @Arguments
  if ($LASTEXITCODE -ne 0) {
    throw "Supabase CLI failed with exit code $LASTEXITCODE."
  }
}

try {
  if (-not (Test-Path (Join-Path $nodeDirectory 'node.exe'))) {
    throw 'Node.js was not found. Install Node.js LTS and reopen PowerShell.'
  }
  if (-not (Test-Path $rateLimitSql)) {
    throw "Rate-limit SQL file was not found: $rateLimitSql"
  }

  $env:PATH = "$nodeDirectory;$env:PATH"
  Set-Location $projectRoot

  $setupComplete = (
    Read-Host 'Has the assistant already been set up once? (Y/N)'
  ).Trim().ToUpperInvariant() -eq 'Y'
  Write-Host 'The Supabase token is entered at a hidden prompt.'
  $accessToken = Read-HiddenValue 'Paste your Supabase Personal Access Token'
  $env:SUPABASE_ACCESS_TOKEN = $accessToken

  if (-not $setupComplete) {
    Write-Host 'Applying the rate-limit SQL to the configured Supabase project...'
    Invoke-SupabaseCli db query --linked --project-ref $projectRef --file $rateLimitSql
  }

  $updateGroqKey = (
    Read-Host 'Do you need to save or update the Groq API key? (Y/N)'
  ).Trim().ToUpperInvariant() -eq 'Y'
  if ($updateGroqKey) {
    $groqApiKey = Read-HiddenValue 'Paste your Groq API key'
    $temporaryEnvFile = Join-Path ([IO.Path]::GetTempPath()) (
      'herbal-store-groq-' + [Guid]::NewGuid().ToString('N') + '.env'
    )
    [IO.File]::WriteAllText(
      $temporaryEnvFile,
      "GROQ_API_KEY=$groqApiKey",
      [Text.UTF8Encoding]::new($false)
    )

    Write-Host 'Saving the Groq key as a Supabase server secret...'
    Invoke-SupabaseCli secrets set --project-ref $projectRef --env-file $temporaryEnvFile
  }

  Write-Host 'Deploying the Herbal Store assistant...'
  Invoke-SupabaseCli functions deploy herbal-assistant --project-ref $projectRef --use-api

  Write-Host 'Deployment complete. Open the app and test the Herbal assistant.'
}
finally {
  if ($temporaryEnvFile -and (Test-Path $temporaryEnvFile)) {
    Remove-Item -LiteralPath $temporaryEnvFile -Force
  }
  Remove-Item Env:\SUPABASE_ACCESS_TOKEN -ErrorAction SilentlyContinue
  $accessToken = $null
  $groqApiKey = $null
}
