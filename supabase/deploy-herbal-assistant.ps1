$ErrorActionPreference = 'Stop'

$projectRef = 'lwpgbezayqujjdprppii'
$projectRoot = Split-Path -Parent $PSScriptRoot
$rateLimitSql = Join-Path $PSScriptRoot '03_ai_rate_limit.sql'
$nodeDirectory = 'C:\Program Files\nodejs'
$temporaryEnvFile = $null
$accessToken = $null
$groqApiKeys = $null

function Read-ClipboardValue {
  param([Parameter(Mandatory = $true)][string]$Prompt)

  if (-not (Get-Command Get-Clipboard -ErrorAction SilentlyContinue)) {
    throw 'Get-Clipboard is unavailable. Use Windows PowerShell on Windows.'
  }

  Write-Host $Prompt
  [void](Read-Host 'After copying the value, press Enter here')

  $clipboardText = Get-Clipboard -Raw
  if ([string]::IsNullOrWhiteSpace($clipboardText)) {
    throw 'The clipboard is empty. Copy the requested value and try again.'
  }

  return $clipboardText.Trim()
}

function Read-GroqKeyPoolFromClipboard {
  $clipboardValue = Read-ClipboardValue (
    'Copy one or more Groq API keys, separated by commas or new lines.'
  )
  $keys = @(
    $clipboardValue -split '[,\r\n]+' |
      ForEach-Object { $_.Trim() } |
      Where-Object { $_.Length -gt 0 }
  )
  if ($keys.Count -eq 0) {
    throw 'Provide at least one Groq API key.'
  }
  if (@($keys | Where-Object { -not $_.StartsWith('gsk_', [StringComparison]::Ordinal) }).Count -gt 0) {
    throw 'Each clipboard entry must be a Groq API key beginning with gsk_.'
  }

  return ($keys -join ',')
}

function Invoke-SupabaseCli {
  param([Parameter(ValueFromRemainingArguments = $true)][string[]]$Arguments)

  & npx.cmd --yes supabase@3 @Arguments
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
  $accessToken = Read-ClipboardValue (
    'Copy the SUPABASE Personal Access Token (starts with sbp_; not a Groq key) to the clipboard.'
  )
  if (-not $accessToken.StartsWith('sbp_', [StringComparison]::Ordinal)) {
    throw 'Wrong token type. Copy a Supabase Personal Access Token beginning with sbp_, not a Groq API key.'
  }
  $env:SUPABASE_ACCESS_TOKEN = $accessToken

  if (-not $setupComplete) {
    Write-Host 'Applying the rate-limit SQL to the configured Supabase project...'
    Invoke-SupabaseCli db query "--remote=$projectRef" --file $rateLimitSql
  }

  $updateGroqKey = (
    Read-Host 'Do you need to save or update the Groq API key? (Y/N)'
  ).Trim().ToUpperInvariant() -eq 'Y'
  if ($updateGroqKey) {
    $groqApiKeys = Read-GroqKeyPoolFromClipboard
    $temporaryEnvFile = Join-Path ([IO.Path]::GetTempPath()) (
      'herbal-store-groq-' + [Guid]::NewGuid().ToString('N') + '.env'
    )
    [IO.File]::WriteAllText(
      $temporaryEnvFile,
      "GROQ_API_KEYS=$groqApiKeys",
      [Text.UTF8Encoding]::new($false)
    )

    Write-Host 'Saving the Groq key pool as a Supabase server secret...'
    Invoke-SupabaseCli secrets set "--remote=$projectRef" --env-file $temporaryEnvFile
  }

  Write-Host 'Deploying the Herbal Store assistant...'
  Invoke-SupabaseCli functions deploy herbal-assistant "--remote=$projectRef" --use-api

  Write-Host 'Deployment complete. Open the app and test the Herbal assistant.'
}
finally {
  if ($temporaryEnvFile -and (Test-Path $temporaryEnvFile)) {
    Remove-Item -LiteralPath $temporaryEnvFile -Force
  }
  Remove-Item Env:\SUPABASE_ACCESS_TOKEN -ErrorAction SilentlyContinue
  $accessToken = $null
  $groqApiKeys = $null
}
