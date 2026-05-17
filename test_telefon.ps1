# Telefon Bağlantı Test Scripti

Write-Host "`n🔍 Telefon bağlantısı kontrol ediliyor...`n" -ForegroundColor Cyan

# Android SDK platform-tools yolunu bul
$androidHome = $env:ANDROID_HOME
if (-not $androidHome) {
    $androidHome = "$env:LOCALAPPDATA\Android\Sdk"
}

$adbPath = "$androidHome\platform-tools\adb.exe"

if (Test-Path $adbPath) {
    Write-Host "✅ ADB bulundu: $adbPath`n" -ForegroundColor Green
    
    # ADB sunucusunu başlat
    & $adbPath start-server | Out-Null
    
    # Cihazları listele
    Write-Host "📱 Bağlı cihazlar:" -ForegroundColor Yellow
    & $adbPath devices -l
    
    Write-Host "`n💡 İPUÇLARI:" -ForegroundColor Cyan
    Write-Host "   • Liste boşsa: USB Debugging açık mı kontrol et" -ForegroundColor White
    Write-Host "   • 'unauthorized' yazıyorsa: Telefonda izin ver" -ForegroundColor White
    Write-Host "   • Cihaz görünüyorsa: Android Studio'da da görünecek!`n" -ForegroundColor Green
} else {
    Write-Host "⚠️  ADB bulunamadı. Android Studio içinden kontrol et.`n" -ForegroundColor Yellow
}
