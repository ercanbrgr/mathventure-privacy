@echo off
echo Math Macera - Ses Dosyalari Indiriliyor...
echo.

cd app\src\main\res\raw

echo [1/8] sound_click.mp3 indiriliyor...
curl -L -o sound_click.mp3 "https://assets.mixkit.co/active_storage/sfx/2571/2571-preview.mp3"

echo [2/8] sound_correct.mp3 indiriliyor...
curl -L -o sound_correct.mp3 "https://assets.mixkit.co/active_storage/sfx/1435/1435-preview.mp3"

echo [3/8] sound_wrong.mp3 indiriliyor...
curl -L -o sound_wrong.mp3 "https://assets.mixkit.co/active_storage/sfx/1473/1473-preview.mp3"

echo [4/8] sound_star.mp3 indiriliyor...
curl -L -o sound_star.mp3 "https://assets.mixkit.co/active_storage/sfx/1443/1443-preview.mp3"

echo [5/8] sound_coin.mp3 indiriliyor...
curl -L -o sound_coin.mp3 "https://assets.mixkit.co/active_storage/sfx/1998/1998-preview.mp3"

echo [6/8] sound_achievement.mp3 indiriliyor...
curl -L -o sound_achievement.mp3 "https://assets.mixkit.co/active_storage/sfx/1455/1455-preview.mp3"

echo [7/8] bg_music_menu.mp3 indiriliyor...
curl -L -o bg_music_menu.mp3 "https://assets.mixkit.co/active_storage/sfx/2000/2000-preview.mp3"

echo [8/8] bg_music_game.mp3 indiriliyor...
curl -L -o bg_music_game.mp3 "https://assets.mixkit.co/active_storage/sfx/2001/2001-preview.mp3"

echo.
echo Tamamlandi! 8 ses dosyasi indirildi.
echo.
echo Not: Preview/kisa versiyonlar indirildi.
echo Daha iyi kalite icin tam versiyonlari indirin:
echo https://mixkit.co/free-sound-effects/
echo.
pause
