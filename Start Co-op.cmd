@echo off
cd /d "%~dp0"
set "HAS_SPLASH=0"
for %%F in (splash.jpg splash.jpeg splash.png splash.bmp splash.mp3 splash.wav) do if exist "%%F" set "HAS_SPLASH=1"
if "%HAS_SPLASH%"=="1" powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "$s = Get-Content -Raw -LiteralPath '%~f0'; Invoke-Expression $s.Substring($s.IndexOf('#PS_START#'))"
start "" "PlantsVsZombiesRH.exe"
exit /b
#PS_START#
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
Add-Type -TypeDefinition @"
using System;
using System.Text;
using System.Runtime.InteropServices;
public static class SplashAudio {
    [DllImport("winmm.dll", CharSet = CharSet.Unicode)]
    public static extern int mciSendString(string command, StringBuilder buffer, int bufferSize, IntPtr hwndCallback);
}
"@
$dir = Get-Location
$imgPath = @('splash.jpg','splash.jpeg','splash.png','splash.bmp') | ForEach-Object { Join-Path $dir $_ } | Where-Object { Test-Path $_ } | Select-Object -First 1
$audPath = @('splash.mp3','splash.wav') | ForEach-Object { Join-Path $dir $_ } | Where-Object { Test-Path $_ } | Select-Object -First 1
if ($audPath) {
    [SplashAudio]::mciSendString("open `"$audPath`" alias splash_bgm", $null, 0, [IntPtr]::Zero) | Out-Null
    [SplashAudio]::mciSendString("play splash_bgm", $null, 0, [IntPtr]::Zero) | Out-Null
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
$form.Add_Shown({ $timer.Start() })
[void]$form.ShowDialog()
$timer.Dispose()
if ($img) { $img.Dispose() }
$form.Dispose()
if ($audPath) {
    [SplashAudio]::mciSendString("stop splash_bgm", $null, 0, [IntPtr]::Zero) | Out-Null
    [SplashAudio]::mciSendString("close splash_bgm", $null, 0, [IntPtr]::Zero) | Out-Null
}
