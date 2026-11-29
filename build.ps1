# Makes web\index.html from google\Index.html: the same app, but it keeps everything on the
# device (and, if you sign in, in your own Google Drive), can be installed on a phone, and works offline.
# Run this after every change to google\Index.html, then upload the web folder again.
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$src = Join-Path $here "..\google\Index.html"
$dst = Join-Path $here "index.html"
$html = [System.IO.File]::ReadAllText($src, [System.Text.Encoding]::UTF8)
# The Google client ID (for syncing via Google Drive) stays in its own file next to this script.
$idFile = Join-Path $here "google-client-id.txt"
$clientId = ""
if (Test-Path $idFile) { $clientId = (Get-Content $idFile -Raw).Trim() }
if ($clientId -and $clientId -notmatch '^[0-9a-z-]+\.apps\.googleusercontent\.com$') { throw "google-client-id.txt bevat geen geldige Client ID" }
$inject = @'
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="description" content="Je eigen huishoudboekje: uitgaven, budget, vaste kosten, vermogen, kinderen en samen met je partner.">
<link rel="manifest" href="manifest.webmanifest">
<link rel="icon" href="icon.svg" type="image/svg+xml">
<link rel="apple-touch-icon" href="icon-180.png">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-title" content="FinAura">
<meta name="apple-mobile-web-app-status-bar-style" content="default">
<script>window.FINAURA_WEB = true; window.FINAURA_GOOGLE_CLIENT_ID = "__CLIENT_ID__";</script>
'@
$inject = $inject.Replace("__CLIENT_ID__", $clientId)
$marker = '<meta name="theme-color" content="#FAF5F7">'
if (-not $html.Contains($marker)) { throw "Kan de plaats voor de web-app-regels niet vinden in Index.html" }
$html = $html.Replace($marker, $marker + "`n" + $inject.Trim())
[System.IO.File]::WriteAllText($dst, $html, (New-Object System.Text.UTF8Encoding($false)))
if ($clientId) { "web\index.html gemaakt (met synchronisatie via Google Drive)" } else { "web\index.html gemaakt (zonder Google: google-client-id.txt ontbreekt)" }
