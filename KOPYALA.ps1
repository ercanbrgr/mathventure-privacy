# BRGR REÇETE SİSTEMİ - OTOMATİK KURULUM SCRİPTİ
# Bu scripti PowerShell'de çalıştırın (Sağ tık -> Run with PowerShell)

$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "BRGR REÇETE SİSTEMİ - KURULUM BAŞLIYOR" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$kaynak = "C:\Users\yapic\OneDrive\Belgeler\verdent-projects"
$hedef = "C:\Users\yapic\OneDrive\Desktop\akilli-kasa1-main"

# Hedef klasörü kontrol et
if (-not (Test-Path $hedef)) {
    Write-Host "HATA: Proje klasörü bulunamadı!" -ForegroundColor Red
    Write-Host "Klasör: $hedef" -ForegroundColor Yellow
    Read-Host "Devam etmek için ENTER'a basın"
    exit
}

Write-Host "✓ Proje klasörü bulundu" -ForegroundColor Green
Write-Host ""

# 1. RecipeManager.tsx kopyala
Write-Host "[1/3] RecipeManager.tsx kopyalanıyor..." -ForegroundColor Yellow
$src1 = Join-Path $kaynak "RecipeManager.tsx"
$dst1 = Join-Path $hedef "src\components\RecipeManager.tsx"
Copy-Item -Path $src1 -Destination $dst1 -Force
Write-Host "      ✓ Tamamlandı: $dst1" -ForegroundColor Green

# 2. QuickSale güncellemesi için yedek
Write-Host "[2/3] QuickSale.tsx yedeği alınıyor..." -ForegroundColor Yellow
$quickSale = Join-Path $hedef "src\components\QuickSale.tsx"
if (Test-Path $quickSale) {
    $yedek = $quickSale + ".backup_" + (Get-Date -Format "yyyyMMdd_HHmmss")
    Copy-Item -Path $quickSale -Destination $yedek -Force
    Write-Host "      ✓ Yedek: $yedek" -ForegroundColor Green
}

# 3. Güncellenecek dosyaları listele
Write-Host "[3/3] Güncellenecek dosyalar:" -ForegroundColor Yellow
Write-Host "      • $hedef\src\lib\supabase.ts" -ForegroundColor Cyan
Write-Host "      • $hedef\src\components\QuickSale.tsx" -ForegroundColor Cyan
Write-Host "      • $hedef\src\components\Reports.tsx" -ForegroundColor Cyan
Write-Host "      • $hedef\src\App.tsx" -ForegroundColor Cyan
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "DOSYA KOPYALAMA TAMAMLANDI!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "SONRAKİ ADIMLAR:" -ForegroundColor Yellow
Write-Host "1. verdent-projects klasöründeki KURULUM_KILAVUZU.md dosyasını açın" -ForegroundColor White
Write-Host "2. Adım adım talimatları takip edin" -ForegroundColor White
Write-Host "3. SQL dosyasını Supabase'de çalıştırın" -ForegroundColor White
Write-Host "4. Diğer dosyaları güncelleyin" -ForegroundColor White
Write-Host ""

Write-Host "Kılavuz konumu:" -ForegroundColor Cyan
Write-Host "$kaynak\KURULUM_KILAVUZU.md" -ForegroundColor White
Write-Host ""

Read-Host "Devam etmek için ENTER'a basın"
