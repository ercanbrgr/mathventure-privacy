$rawPath = "app\src\main\res\raw"

$sounds = @{
    "sound_click.mp3" = "https://assets.mixkit.co/sfx/download/mixkit-click-melodic-tone-1084.wav"
    "sound_correct.mp3" = "https://assets.mixkit.co/sfx/download/mixkit-correct-answer-tone-2870.wav"
    "sound_wrong.mp3" = "https://assets.mixkit.co/sfx/download/mixkit-wrong-answer-bass-buzz-948.wav"
    "sound_star.mp3" = "https://assets.mixkit.co/sfx/download/mixkit-achievement-bell-600.wav"
    "sound_coin.mp3" = "https://assets.mixkit.co/sfx/download/mixkit-coin-win-notification-1992.wav"
    "sound_achievement.mp3" = "https://assets.mixkit.co/sfx/download/mixkit-video-game-win-2016.wav"
    "bg_music_menu.mp3" = "https://assets.mixkit.co/music/download/mixkit-tech-house-vibes-130.mp3"
    "bg_music_game.mp3" = "https://assets.mixkit.co/music/download/mixkit-games-worldbeat-466.mp3"
}

Write-Host "`n=== Math Macera - Ses Indirme Basladi ===`n" -ForegroundColor Cyan

$total = $sounds.Count
$current = 0
$success = 0

foreach ($sound in $sounds.GetEnumerator()) {
    $current++
    $fileName = $sound.Key
    $url = $sound.Value
    $filePath = Join-Path $rawPath $fileName
    
    Write-Host "[$current/$total] Indiriliyor: $fileName" -NoNewline
    
    try {
        Invoke-WebRequest -Uri $url -OutFile $filePath -UseBasicParsing -ErrorAction Stop
        Write-Host " OK" -ForegroundColor Green
        $success++
    }
    catch {
        Write-Host " HATA" -ForegroundColor Red
        Write-Host "  Hata detayi: $($_.Exception.Message)" -ForegroundColor Yellow
    }
}

Write-Host "`n=== Sonuc ===" -ForegroundColor Cyan
Write-Host "Basarili: $success/$total" -ForegroundColor Green
Write-Host "Basarisiz: $($total - $success)" -ForegroundColor Red

if ($success -eq $total) {
    Write-Host "`nTEBRIKLER! Tum ses dosyalari indirildi!" -ForegroundColor Green
    Write-Host "Simdi Android Studio'da:" -ForegroundColor Yellow
    Write-Host "  1. Build > Clean Project" -ForegroundColor White
    Write-Host "  2. Build > Rebuild Project" -ForegroundColor White
    Write-Host "  3. Run > Run 'app'" -ForegroundColor White
} else {
    Write-Host "`nBazı dosyalar indirilemedi. Tekrar deneyin veya manuel indirin." -ForegroundColor Yellow
}

Write-Host ""
