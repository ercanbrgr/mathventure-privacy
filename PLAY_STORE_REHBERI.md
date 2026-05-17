# 🏪 PLAY STORE'A YÜKLEME REHBERİ

## 🎯 2 TİP APK VAR:

### 1️⃣ DEBUG APK (Test için)
- Hemen oluşturulur
- Herhangi bir telefona yüklenebilir
- Play Store'a YÜKLENEMEZ
- Test için mükemmel

### 2️⃣ SIGNED RELEASE APK (Play Store için)
- Keystore ile imzalanır
- Play Store'a yüklenebilir
- Uygulamayı güncellemek için gerekli

---

## ⚡ HIZLI: DEBUG APK OLUŞTUR (1-2 dakika)

### Android Studio'da:

```
1. Build > Build Bundle(s) / APK(s) > Build APK(s)

2. Bekle (~1-2 dakika)

3. Alt panelde "BUILD SUCCESSFUL" göreceksin

4. Sağ altta bildirim çıkacak:
   "APK(s) generated successfully"
   └─ "locate" linkine tıkla

5. APK dosyası açılır:
   app-debug.apk (~15-20 MB)
```

### APK Konumu:
```
C:\Users\yapic\OneDrive\Belgeler\verdent-projects\.worktrees\OYUN5555\app\build\outputs\apk\debug\app-debug.apk
```

### Bu APK ile:
- ✅ Herhangi bir telefona yükle (USB veya Bluetooth)
- ✅ Arkadaşlara gönder
- ✅ Test et
- ❌ Play Store'a YÜKLEYEMEZSIN

---

## 🏪 PLAY STORE İÇİN: SIGNED RELEASE APK OLUŞTUR

### ADIM 1: Keystore Oluştur (İlk kez, bir kere)

Android Studio'da:

```
1. Build > Generate Signed Bundle / APK...

2. "APK" seç > Next

3. "Create new..." butonuna tıkla

4. Keystore bilgilerini doldur:
   ┌─────────────────────────────────────────┐
   │ Key store path:                         │
   │ C:\Users\yapic\mathventure-key.jks      │
   │                                         │
   │ Password: *********                     │
   │ Confirm: *********                      │
   │                                         │
   │ Key:                                    │
   │ Alias: mathventure-key                  │
   │ Password: *********                     │
   │ Confirm: *********                      │
   │ Validity: 25 (years)                    │
   │                                         │
   │ Certificate:                            │
   │ First and Last Name: [İsmin]            │
   │ Organization: [Şirket/Kişi adın]        │
   │ City: [Şehir]                           │
   │ Country Code: TR                        │
   └─────────────────────────────────────────┘

5. OK > Next

6. Build Variant: release seç

7. Signature Versions: V1 ve V2 işaretle

8. Finish

9. Bekle (~2-3 dakika)

10. "APK(s) generated successfully"
    └─ locate > app-release.apk
```

### ⚠️ ÖNEMLİ: KEYSTORE'U SAKLA!

```
Keystore dosyası: mathventure-key.jks
Şifreler: Kaydet!

KAYBET = UYGULAMAYI GÜNCELLEYEMEZSİN!
```

---

### ADIM 2: Signed APK Konumu

```
C:\Users\yapic\OneDrive\Belgeler\verdent-projects\.worktrees\OYUN5555\app\release\app-release.apk
```

Bu dosyayı Play Store'a yükleyebilirsin!

---

## 📱 PLAY STORE'A NASIL YÜKLENİR?

### 1. Google Play Console'a Git
```
https://play.google.com/console
```

### 2. Uygulama Oluştur
```
1. "Uygulama oluştur" butonuna tıkla
2. Uygulama adı: Math Macera
3. Dil: Türkçe
4. Uygulama veya oyun: Oyun
5. Ücretsiz mi ücretli mi: Ücretsiz
6. Bildirimler kabul et
7. Oluştur
```

### 3. Mağaza Sayfasını Doldur

**Uygulama ayrıntıları:**
```
Kısa açıklama (80 karakter):
"6-10 yaş çocuklar için eğlenceli matematik oyunu. Macera haritasında ilerle, sorular çöz!"

Tam açıklama (4000 karakter):
"Math Macera, 6-10 yaş arası çocuklar için tasarlanmış eğlenceli ve eğitici bir matematik oyunudur.

🎮 ÖZELLİKLER:
• 12 farklı macera seviyesi
• Toplama, çıkarma, çarpma ve bölme işlemleri
• Her seviyede 5 soru
• Yıldız ve altın kazanma sistemi
• Avatar özelleştirme (6 karakter)
• Başarım rozet sistemi (15 rozet)
• Ebeveyn paneli (ilerleme takibi)
• Renkli ve çocuk dostu tasarım
• Ses efektleri ve müzik

🎯 EĞİTİM İÇERİĞİ:
Seviye 1-3: Toplama işlemleri
Seviye 4-6: Çıkarma işlemleri
Seviye 7-9: Karışık işlemler
Seviye 10-12: Çarpma ve bölme

👨‍👩‍👧 EBEVEYNLER İÇİN:
• Çocuğunuzun ilerlemesini takip edin
• Hangi konularda zorlandığını görün
• PIN korumalı ebeveyn paneli
• Reklamsız ve güvenli

Çocuklarınız oynarken öğrensin, eğlenirken gelişsin!"

Kategori: Eğitim
E-posta: [E-posta adresin]
Gizlilik politikası: [Opsiyonel]
```

**Grafikler (Gerekli):**
```
- Uygulama simgesi: 512x512 PNG
- Öne çıkan grafik: 1024x500 PNG
- Ekran görüntüleri: En az 2 adet (telefon)
  - Boyut: 320-3840 piksel (en-boy oranı: 16:9 veya 9:16)
  - Ana menü ekranı
  - Harita ekranı
  - Soru ekranı
  - Sonuç ekranı
```

### 4. İçerik Derecelendirmesi
```
1. "İçerik derecelendirmesi" bölümüne git
2. E-posta gir
3. Kategori: Oyunlar seç
4. Soruları cevapla:
   - Şiddet içeriği var mı? HAYIR
   - Cinsel içerik var mı? HAYIR
   - Küfür var mı? HAYIR
   - Uyuşturucu var mı? HAYIR
   - Korku unsuru var mı? HAYIR
   - Simülasyon kumar var mı? HAYIR
   - Sosyal özellik var mı? HAYIR
   - Kullanıcı paylaşımı var mı? HAYIR
   - Kişisel bilgi toplama var mı? HAYIR
   - Uygulama içi satın alma var mı? HAYIR
5. Hesapla
6. Sonuç: 3+ (Herkes için uygun)
```

### 5. Hedef Kitle
```
1. Yaş aralığı: 6-8 yaş
2. Reklam var mı: HAYIR (şimdilik)
3. Kaydet
```

### 6. APK Yükle
```
1. "Sürümler" > "Üretim" bölümüne git
2. "Yeni sürüm oluştur" tıkla
3. app-release.apk dosyasını yükle
4. Sürüm adı: 1
5. Sürüm notları:
   "İlk sürüm!
   • 12 seviye matematik macerası
   • 6 oyun karakteri
   • 15 başarım rozeti
   • Ebeveyn takip paneli"
6. Kaydet
7. "İncelemeye gönder" tıkla
```

### 7. İnceleme Süreci
```
⏳ 1-3 gün içinde onay
✅ Onaylandı = Play Store'da yayında!
❌ Red = Sorunları düzelt, tekrar gönder
```

---

## 🚀 HIZLI BAŞLANGIÇ (ŞİMDİ YAPILACAKLAR)

### Test için (Hemen):
```
1. Android Studio'da: Build > Build Bundle(s) / APK(s) > Build APK(s)
2. app-debug.apk al
3. Telefona yükle ve test et
```

### Play Store için (Sonra):
```
1. Build > Generate Signed Bundle / APK...
2. Keystore oluştur
3. app-release.apk al
4. Play Console'da uygulama oluştur
5. Mağaza sayfasını doldur
6. APK yükle
7. İncelemeye gönder
```

---

## 📋 GEREKLİ DOSYALAR LİSTESİ

### Play Store için hazırlanması gerekenler:

✅ **APK Dosyası**
- app-release.apk (İmzalı)

✅ **Grafikler**
- [ ] Uygulama simgesi (512x512)
- [ ] Öne çıkan grafik (1024x500)
- [ ] Ekran görüntüleri (4-8 adet)
  - [ ] Ana menü
  - [ ] Harita
  - [ ] Soru ekranı
  - [ ] Sonuç ekranı

✅ **Metinler**
- [x] Kısa açıklama (80 karakter)
- [x] Tam açıklama (4000 karakter)
- [x] Sürüm notları

✅ **Bilgiler**
- [ ] E-posta adresi
- [ ] Kategori: Eğitim
- [ ] Hedef kitle: 6-8 yaş

---

## 💡 İPUÇLARI

### Keystore Güvenliği:
```
✅ Keystore'u yedekle (Cloud, USB)
✅ Şifreleri güvenli yerde sakla (Not defteri, şifre yöneticisi)
❌ Keystore'u kaydetme = Uygulamayı güncelleyemezsin!
```

### İlk Sürüm:
```
- Basit tut, sonra güncellersin
- Birkaç arkadaşına test ettir
- Geri bildirimleri topla
- Hataları düzelt
- Sonra Play Store'a gönder
```

### Grafik Tasarımı:
```
- Canva.com kullan (ücretsiz)
- Oyundan ekran görüntüleri al
- Basit ve renkli tut
- Çocuk dostu tasarım
```

---

## 🎯 ÖZET - SIRAYLA YAP:

**BUGÜN (Test):**
1. Build > Build APK(s)
2. app-debug.apk al
3. Telefona yükle
4. Oyna ve test et

**YARIN (Play Store Hazırlık):**
1. Grafikleri hazırla (simge, ekran görüntüleri)
2. Açıklamaları yaz
3. Keystore oluştur
4. Signed APK oluştur

**YARINONRA (Yükleme):**
1. Play Console'a gir
2. Uygulama oluştur
3. Mağaza sayfasını doldur
4. APK yükle
5. İncelemeye gönder

**1-3 GÜN SONRA:**
✅ Play Store'da YAYINDA!

---

**🚀 İYİ ŞANslar!**
