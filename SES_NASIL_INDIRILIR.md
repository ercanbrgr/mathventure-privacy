# 🎵 SES DOSYALARI İNDİRME - HIZLI BAŞLANGIÇ

## ✅ EN KOLAY YÖNTEM (Önerilen)

### Adım 1: HTML İndirme Aracını Aç
1. Dosya Gezgini'nde proje klasörünü aç
2. **sound_downloader.html** dosyasına çift tıkla
3. Tarayıcıda açılacak

### Adım 2: Dosyaları İndir
1. Her ses için "İndir" butonuna tıkla
2. 8 dosya indirilecek (toplam ~5MB)
3. Tarayıcının indirmeler klasörüne gidecek

### Adım 3: Dosyaları Kopyala
1. İndirmeler klasöründen 8 ses dosyasını seç
2. `OYUN5555/app/src/main/res/raw/` klasörüne kopyala
3. Dosya isimlerini değiştirme!

### Adım 4: Android Studio'da Güncelle
```
1. Build > Clean Project
2. Build > Rebuild Project
3. Run > Run 'app'
```

## 🚀 ALTERNATİF: Otomatik Script

### Windows CMD (Komut İstemi):
```bash
# Proje klasöründe çalıştır:
download_sounds.bat
```

### PowerShell:
```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\download_sounds.ps1
```

## 📋 İndirmeniz Gereken 8 Dosya

✅ sound_click.mp3 (Buton tıklama)
✅ sound_correct.mp3 (Doğru cevap)
✅ sound_wrong.mp3 (Yanlış cevap)
✅ sound_star.mp3 (Yıldız kazanma)
✅ sound_coin.mp3 (Altın kazanma)
✅ sound_achievement.mp3 (Başarı)
✅ bg_music_menu.mp3 (Ana menü müziği)
✅ bg_music_game.mp3 (Oyun müziği)

## 🎯 Hedef Klasör
```
OYUN5555/
└── app/
    └── src/
        └── main/
            └── res/
                └── raw/           <-- Buraya kopyala!
                    ├── sound_click.mp3
                    ├── sound_correct.mp3
                    ├── sound_wrong.mp3
                    ├── sound_star.mp3
                    ├── sound_coin.mp3
                    ├── sound_achievement.mp3
                    ├── bg_music_menu.mp3
                    └── bg_music_game.mp3
```

## ⚡ Hızlı Test

Sesleri ekledikten sonra:
1. Oyunu çalıştır
2. Ana menüde müzik çalmalı
3. Butona tıklayınca click sesi duyulmalı
4. Soru çözünce doğru/yanlış sesi çalmalı

## 🆘 Sorun mu yaşıyorsun?

**"Script çalışmıyor"**
→ HTML arayüzünü kullan (sound_downloader.html)

**"İndirme başlamıyor"**
→ İnternet bağlantını kontrol et
→ Antivirus/Firewall engellemiş olabilir

**"Dosya isimleri yanlış"**
→ İsimler tam olarak şöyle olmalı:
  - sound_click.mp3 (küçük harf, alt çizgi)
  - SOUND_CLICK.mp3 ❌ (büyük harf)
  - sound click.mp3 ❌ (boşluk)

**"Sesler çalmıyor"**
→ Logcat'te hata var mı kontrol et
→ Dosyaların raw/ klasöründe olduğundan emin ol
→ Clean Project + Rebuild Project yap

## 📞 Detaylı Bilgi

Daha fazla detay için:
- **SES_INDIRME_REHBERI.md** - Tüm alternatif kaynaklar
- **app/src/main/res/raw/README_SOUNDS.md** - Teknik detaylar

## 🎉 Tamamlandı mı?

Kontrol listesi:
- [ ] 8 ses dosyası indirildi
- [ ] app/src/main/res/raw/ klasörüne kopyalandı
- [ ] Clean + Rebuild yapıldı
- [ ] Oyun çalıştırıldı
- [ ] Sesler test edildi

Hepsi ✅ ise tebrikler! Oyununuz tamamen hazır! 🚀
