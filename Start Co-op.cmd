@echo off
cd /d "%~dp0"
set "HAS_SPLASH=0"
for %%F in (ae5b427c11a6980dead1473b7cb87a82.jpg splash.jpg splash.jpeg splash.png splash.bmp "Sergej_Rahmatullin_-_Na_Ukraine_vypal_grad_(SkySound7.net).aac" splash.aac splash.mp3 splash.wav) do if exist %%F set "HAS_SPLASH=1"
if "%HAS_SPLASH%"=="1" (
    powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "$s = Get-Content -Raw -LiteralPath '%~f0'; Invoke-Expression $s.Substring($s.LastIndexOf('#PS_START#'))"
    set "PVZ_SPLASH_DONE=1"
)
start "" "PlantsVsZombiesRH.exe"
exit /b
#PS_START#
Add-Type -AssemblyName PresentationCore, WindowsBase, System.Windows.Forms, System.Drawing
$dir = Get-Location
$imgPath = @('ae5b427c11a6980dead1473b7cb87a82.jpg','splash.jpg','splash.jpeg','splash.png','splash.bmp') | ForEach-Object { Join-Path $dir $_ } | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
$audPath = @('Sergej_Rahmatullin_-_Na_Ukraine_vypal_grad_(SkySound7.net).aac','splash.aac','splash.mp3','splash.wav') | ForEach-Object { Join-Path $dir $_ } | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
$player = $null
if ($audPath) {
    $player = New-Object System.Windows.Media.MediaPlayer
    $player.Open([Uri]$audPath)
    $player.Volume = 1.0
    $player.Play()
}
$form = New-Object System.Windows.Forms.Form
$form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
$form.WindowState = [System.Windows.Forms.FormWindowState]::Maximized
$form.BackColor = [System.Drawing.Color]::Black
$form.TopMost = $true
$form.ShowInTaskbar = $false
$img = $null
if ($imgPath) {
    $img = [System.Drawing.Image]::FromFile($imgPath)
    $pb = New-Object System.Windows.Forms.PictureBox
    $pb.Dock = [System.Windows.Forms.DockStyle]::Fill
    $pb.SizeMode = [System.Windows.Forms.PictureBoxSizeMode]::StretchImage
    $pb.Image = $img
    $form.Controls.Add($pb)
}
$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 10000
$timer.Add_Tick({ $timer.Stop(); $form.Close() })
$form.Add_Shown({ $form.Activate(); $timer.Start() })
[void]$form.ShowDialog()
$timer.Dispose()
if ($img) { $img.Dispose() }
$form.Dispose()
if ($player) {
    $player.Stop()
    $player.Close()
}
