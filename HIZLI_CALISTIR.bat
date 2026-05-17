@echo off
echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║           🚀 OYUNU CALISTIR (HIZLI)                  ║
echo ╚═══════════════════════════════════════════════════════╝
echo.
echo [1/4] Gradle Wrapper olusturuluyor...
echo.

cd /d "%~dp0"

REM Gradle wrapper varsa kullan, yoksa Android Studio kullanacak
if exist gradlew.bat (
    echo ✅ Gradle wrapper bulundu
    echo.
    echo [2/4] Clean Project...
    call gradlew.bat clean
    echo.
    echo [3/4] Build Project...
    call gradlew.bat assembleDebug
    echo.
    echo [4/4] App yukleniyor...
    call gradlew.bat installDebug
    echo.
    echo ╔═══════════════════════════════════════════════════════╗
    echo ║              ✅ OYUN CIHAZA YUKLENDI!                ║
    echo ║                                                       ║
    echo ║  Telefonunda Math Macera uygulamasını aç!           ║
    echo ╚═══════════════════════════════════════════════════════╝
    echo.
) else (
    echo ⚠️  Gradle wrapper henüz hazır değil
    echo.
    echo Android Studio'dan çalıştır:
    echo   1. Üstten telefonu seç
    echo   2. Build ^> Clean Project
    echo   3. Build ^> Rebuild Project  
    echo   4. Yeşil ▶️ Play butonuna bas
    echo.
)

pause
