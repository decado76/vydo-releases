# What a new user does, checked end to end: install, create the owner, add a library, scan, play, restart, uninstall.
# With -Old, the older version is installed and set up first and then upgraded, and its data must survive.
# Meant for a throwaway machine: it installs Vydo Server for the current user. -Url skips installing and only checks a
# server that is already running and has no owner yet.
param([string]$New = '', [string]$Old = '', [string]$Version = '', [string]$Url = '')
$ErrorActionPreference = 'Stop'
$base = if ($Url) { $Url } else { 'http://localhost:8420' }
$script:auth = @{ 'X-Vydo-Client' = 'smoke' }
function Say($m) { Write-Host "ok  $m" }
function Api($method, $path, $body = $null) {
    $a = @{ Method = $method; Uri = "$base/api/v1$path"; Headers = $script:auth; UseBasicParsing = $true }
    if ($null -ne $body) { $a.Body = ($body | ConvertTo-Json -Depth 6); $a.ContentType = 'application/json' }
    Invoke-RestMethod @a
}
function Refused([scriptblock]$b, [int]$status, $what) {
    try { & $b | Out-Null } catch { if ([int]$_.Exception.Response.StatusCode -eq $status) { Say $what; return }; throw }
    throw "$what was accepted"
}
function WaitFor([scriptblock]$b, [int]$seconds, $what) {
    $until = (Get-Date).AddSeconds($seconds)
    while ((Get-Date) -lt $until) { try { $r = & $b; if ($r) { return $r } } catch { }; Start-Sleep 1 }
    throw "timed out: $what"
}
function Install($dir) {
    $exe = (Get-ChildItem $dir -Filter 'Vydo-Server-*Setup*.exe' | Select-Object -First 1).FullName
    $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User')
    $p = Start-Process $exe -ArgumentList '/S' -PassThru; $null = $p.Handle
    if (-not $p.WaitForExit(240000)) { throw 'the installer did not finish' }
    if ($p.ExitCode -ne 0) { throw "the installer returned $($p.ExitCode)" }
    (WaitFor { Api GET '/info' } 60 'the server answers').version
}
function PlayFirst {
    $item = WaitFor { (Api GET "/libraries/$script:lib/items").items | Select-Object -First 1 } 90 'the film appears'
    $s = Api POST '/playback/start' @{ item_id = $item.id }
    $stream = if ($s.stream_url -match '^http') { $s.stream_url } else { $base + $s.stream_url }
    # HttpClient: Windows PowerShell 5.1 does not accept a Range header in Invoke-WebRequest.
    Add-Type -AssemblyName System.Net.Http
    $http = New-Object System.Net.Http.HttpClient
    $q = New-Object System.Net.Http.HttpRequestMessage ([System.Net.Http.HttpMethod]::Get), $stream
    $q.Headers.Range = New-Object System.Net.Http.Headers.RangeHeaderValue 0, 65535
    $r = $http.SendAsync($q).GetAwaiter().GetResult(); $n = $r.Content.ReadAsByteArrayAsync().GetAwaiter().GetResult().Length
    if ([int]$r.StatusCode -ne 206 -or $n -ne 65536) { throw "stream answered $([int]$r.StatusCode) with $n bytes" }
    Api POST "/playback/$($s.session_id)/stop" @{ position_ms = 1000 } | Out-Null
    Say "plays '$($item.title)' ($($s.decision.method))"
}
$login = @{ username = 'owner'; password = 'smoke-test-only-1' }
$run = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'

if (-not $Url) {
    # 1.3.4 and earlier could not start where Vydo had never been: their installer needed this folder to exist.
    if ($Old) { New-Item -ItemType Directory -Force "$env:LOCALAPPDATA\Vydo\server" | Out-Null }
    $v = Install $(if ($Old) { $Old } else { $New })
    Say "installed $v"
    if (-not $Old -and (Get-ItemProperty $run -Name Vydo -ErrorAction SilentlyContinue)) { throw 'Start with Windows was switched on without asking' }
}
if (-not (Api GET '/setup/status').needs_setup) { throw 'this server already has an owner' }
Refused { Api GET '/libraries' } 401 'nothing is shown without signing in'
$script:auth.Authorization = 'Bearer ' + (Api POST '/setup' $login).token
Say 'owner account created'
$media = Join-Path ([IO.Path]::GetTempPath()) 'vydo-smoke\Films\Smoke Test (2024)'
New-Item -ItemType Directory -Force $media | Out-Null
& ffmpeg -hide_banner -loglevel error -y -f lavfi -i 'testsrc2=size=1280x720:rate=24' -f lavfi -i 'sine=frequency=440' -t 20 -c:v libx264 -preset ultrafast -pix_fmt yuv420p -c:a aac "$media\Smoke Test (2024).mp4"
if ($LASTEXITCODE -ne 0) { throw 'ffmpeg failed' }
(Get-Item "$media\Smoke Test (2024).mp4").LastWriteTime = (Get-Date).AddHours(-1)
$script:lib = (Api POST '/libraries' @{ name = 'Films'; kind = 'movies'; paths = @((Split-Path $media)) }).id
Api POST "/libraries/$script:lib/scan" @{ full = $true } | Out-Null
PlayFirst
$home_ = Invoke-WebRequest -UseBasicParsing "$base/"
if ($home_.Content -notmatch '<div id="root"') { throw 'the web viewer is missing' }
Say 'web viewer served'
$keep = $script:auth.Authorization
$script:auth.Remove('Authorization')
Refused { Api POST '/auth/login' @{ username = 'owner'; password = 'wrong-password-1' } } 401 'a wrong password is refused'
$script:auth.Authorization = $keep

if (-not $Url) {
    if ($Old) { $v = Install $New; Say "upgraded to $v" }
    if ($Version -and $v -ne $Version) { throw "the server says it is $v" }
    $dir = "$env:LOCALAPPDATA\Programs\Vydo Server"
    & powershell -NoProfile -ExecutionPolicy Bypass -File "$dir\vydo-control.ps1" -Action stop -DataDir "$env:LOCALAPPDATA\Vydo\server"
    & powershell -NoProfile -ExecutionPolicy Bypass -File "$dir\vydo-control.ps1" -Action start -DataDir "$env:LOCALAPPDATA\Vydo\server"
    WaitFor { Api GET '/info' } 60 'the server is back' | Out-Null
    PlayFirst
    Say 'still signed in, with the same library, after the restart'
    $p = Start-Process "$dir\Uninstall Vydo Server.exe" -ArgumentList '/S' -PassThru; $p.WaitForExit(60000) | Out-Null
    WaitFor { -not (Test-Path "$dir\bin\vydo-server.exe") } 60 'uninstalled' | Out-Null
    if (-not (Test-Path "$env:LOCALAPPDATA\Vydo\server\vydo.db")) { throw 'uninstalling removed the data folder' }
    Say 'uninstalled; data kept'
}
if ($New -and -not $Old) {
    # The Windows viewer: installs without a server, opens and stays open, and uninstalls without touching server data.
    $exe = (Get-ChildItem $New -Filter 'Vydo-Viewer-*Setup*.exe' | Select-Object -First 1).FullName
    $p = Start-Process $exe -ArgumentList '/S' -PassThru; $null = $p.Handle
    if (-not $p.WaitForExit(240000)) { throw 'the viewer installer did not finish' }
    if ($p.ExitCode -ne 0) { throw "the viewer installer returned $($p.ExitCode)" }
    $e = WaitFor { Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*' | Where-Object { $_.DisplayName -eq 'Vydo' } } 30 'the viewer is listed as installed'
    if ($Version -and $e.DisplayVersion -ne $Version) { throw "the viewer says it is $($e.DisplayVersion)" }
    $at = $e.InstallLocation.Trim('"')
    Say "viewer $($e.DisplayVersion) installed in $at"
    $app = Get-ChildItem $at -Filter '*.exe' | Where-Object { $_.Name -notmatch 'uninstall' } | Select-Object -First 1
    $v = Start-Process $app.FullName -PassThru
    WaitFor { $v.Refresh(); $v.MainWindowTitle } 60 'the viewer window opens' | Out-Null
    Start-Sleep 8; $v.Refresh()
    if ($v.HasExited) { throw "the viewer closed by itself ($($v.ExitCode))" }
    Say "viewer opens ('$($v.MainWindowTitle)') and stays open, with no server on this computer"
    Stop-Process -Id $v.Id -Force; Start-Sleep 2
    Start-Process (Join-Path $at 'uninstall.exe') -ArgumentList '/S' | Out-Null
    WaitFor { -not (Test-Path $app.FullName) } 60 'the viewer is uninstalled' | Out-Null
    if (-not (Test-Path "$env:LOCALAPPDATA\Vydo\server\vydo.db")) { throw 'uninstalling the viewer removed the server data' }
    Say 'viewer uninstalled; server data untouched'
}
Write-Host 'Everything passed.'
