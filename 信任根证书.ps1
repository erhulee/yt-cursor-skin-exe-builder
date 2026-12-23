# 在本机信任本套光标安装程序的自签名根证书（只需运行一次）
$cer = Join-Path $PSScriptRoot 'CursorSetup-SelfSigned.cer'
Import-Certificate -FilePath $cer -CertStoreLocation 'Cert:\CurrentUser\Root'
Write-Host '已信任自签名根证书，双击 一键安装.exe 时发布者将显示为 yt-cursor-skin Local Signing。'
