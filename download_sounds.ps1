# Ses Dosyalarını Otomatik İndirme Scripti

Write-Host "Math Macera - Ses Dosyalari Indiriliyor..." -ForegroundColor Green
Write-Host ""

$rawPath = "app/src/main/res/raw"

# Ses dosyalarini indir (Ücretsiz kaynaklar)
$sounds = @{
    "sound_click" = "https://assets.mixkit.co/active_storage/sfx/2571/2571-preview.mp3"
    "sound_correct" = "https://assets.mixkit.co/active_storage/sfx/1435/1435-preview.mp3"
    "sound_wrong" = "https://assets.mixkit.co/active_storage/sfx/1473/1473-preview.mp3"
    "sound_star" = "https://assets.mixkit.co/active_storage/sfx/1443/1443-preview.mp3"
    "sound_coin" = "https://assets.mixkit.co/active_storage/sfx/1998/1998-preview.mp3"
    "sound_achievement" = "https://assets.mixkit.co/active_storage/sfx/1455/1455-preview.mp3"
    "bg_music_menu" = "https://assets.mixkit.co/active_storage/sfx/2000/2000-preview.mp3"
    "bg_music_game" = "https://assets.mixkit.co/active_storage/sfx/2001/2001-preview.mp3"
}

$total = $sounds.Count
$current = 0

foreach ($sound in $sounds.GetEnumerator()) {
    $current++
    $fileName = "$($sound.Key).mp3"
    $filePath = Join-Path $rawPath $fileName
    
    Write-Host "[$current/$total] Indiriliyor: $fileName" -ForegroundColor Cyan
    
    try {
        Invoke-WebRequest -Uri $sound.Value -OutFile $filePath -UseBasicParsing
        Write-Host "  ✓ Basarili: $fileName" -ForegroundColor Green
    }
    catch {
        Write-Host "  ✗ Hata: $fileName - $($_.Exception.Message)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Tamamlandi! Toplam $current dosya indirildi." -ForegroundColor Green
Write-Host ""
Write-Host "Not: Preview sesleri indirildi. Daha iyi kalite icin:" -ForegroundColor Yellow
Write-Host "1. https://mixkit.co/free-sound-effects/ - Tam versiyonlari indirin" -ForegroundColor Yellow
Write-Host "2. Veya https://freesound.org/ - Daha fazla secenege gozatin" -ForegroundColor Yellow
