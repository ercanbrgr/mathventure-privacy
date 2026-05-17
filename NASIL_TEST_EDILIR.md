# 🎮 MATH MACERA - HIZLI TEST REHBERİ

## ✅ Android Studio KURULU!

Konum: `C:\Program Files\Android\Android Studio`

---

## 🚀 5 ADIMDA TEST ET!

### **ADIM 1: Android Studio'yu Aç**

**Yöntem 1 - Başlat Menüsünden:**
```
1. Windows tuşuna bas
2. "Android Studio" yaz
3. Enter'a bas
```

**Yöntem 2 - Masaüstü/Başlat Menüsü:**
```
Android Studio ikonuna çift tıkla
```

---

### **ADIM 2: Projeyi Aç**

Android Studio açıldığında:

```
1. "Open" butonuna tıkla
   (veya File > Open)

2. Şu klasöre git:
   C:\Users\yapic\OneDrive\Belgeler\verdent-projects\.worktrees\OYUN5555

3. OYUN5555 klasörünü seç

4. "OK" butonuna tıkla
```

**⏳ Gradle Sync başlayacak - 2-3 dakika bekle!**

---

### **ADIM 3: Emulator Oluştur (İlk kez)**

**Emulator yoksa oluştur:**

```
1. Tools > Device Manager
   (veya sağ üstteki telefon ikonu)

2. "Create Device" butonuna tıkla

3. "Phone" kategorisinden "Pixel 5" seç
   > Next

4. System Image seç:
   - API 33 (Android 13.0) önerilen
   - "Download" varsa indir
   > Next

5. Emulator ayarları:
   - AVD Name: Pixel_5_API_33
   - Startup orientation: Portrait
   > Finish
```

**⏳ İlk emulator oluşturma 5-10 dakika sürebilir**

---

### **ADIM 4: Projeyi Temizle ve Build Et**

Android Studio'da:

```
1. Build > Clean Project
   (Bekle ~30 saniye)

2. Build > Rebuild Project
   (Bekle ~1-2 dakika)
```

**✅ Build başarılı olmalı (alt kısımda "Build Successful")**

---

### **ADIM 5: OYUNU ÇALIŞTIR!** 🎮

```
1. Üst menüden cihaz seç:
   [Pixel_5_API_33 ▼]

2. Yeşil Play (▶) butonuna tıkla
   (veya Shift + F10)

3. Emulator açılacak (ilk açılış ~2 dakika)

4. Uygulama yüklenecek (~30 saniye)

5. OYUN BAŞLASIN! 🎉
```

---

## 📱 GERÇEK CİHAZDA TEST (Daha Hızlı!)

Android telefonunuz varsa emulatordan daha hızlı:

### **Telefonu Hazırla:**

```
1. Ayarlar > Telefon Hakkında
2. "Yapı Numarası"na 7 kez tıkla
3. "Geliştirici oldunuz" mesajı çıkacak
4. Geri dön > Geliştirici Seçenekleri
5. "USB Hata Ayıklama"yı AÇ
6. USB kabloyla bilgisayara bağla
7. Telefonda "İzin ver" de
```

### **Android Studio'da:**

```
1. Üstten cihaz seç:
   [Samsung Galaxy ... ▼]

2. Play butonuna bas

3. Telefonda oyun açılacak!
```

---

## 🎯 TEST KONTROL LİSTESİ

Oyun açıldığında test et:

### **Splash Ekranı (2 saniye)**
- [ ] "Math Macera" logosu görünüyor

### **Ana Menü**
- [ ] 🎵 Arka plan müziği çalıyor
- [ ] Oyuncu adı "Kahraman" görünüyor
- [ ] Yıldız: 0, Altın: 0
- [ ] Butonlar: OYNA, KARAKTER, BAŞARILAR, ÇOK OYUNCULU

### **Buton Tıklama**
- [ ] Her butona tıklayınca "tık" sesi geliyor

### **OYNA Butonu > Harita Ekranı**
- [ ] 12 seviye gösteriliyor
- [ ] İlk seviye (1) açık (altın renk)
- [ ] Diğer seviyeler kilitli (gri)
- [ ] Seviye 1'e tıklayınca soru ekranı açılıyor

### **Soru Ekranı**
- [ ] Soru gösteriliyor (örn: "5 + 3 = ?")
- [ ] 4 şık var
- [ ] Timer sayıyor (30 saniye)
- [ ] İlerleme çubuğu var (Soru 1/5)

### **Cevap Verme**
- [ ] Doğru cevap tıklanınca YEŞIL oluyor + 🎵 kutlama sesi
- [ ] Yanlış cevap tıklanınca KIRMIZI + 🎵 hata sesi
- [ ] 5 soru sonra sonuç ekranı

### **Sonuç Ekranı**
- [ ] Doğru cevap sayısı gösteriliyor
- [ ] Yıldız kazanıldı (⭐ 0-3)
- [ ] Altın kazanıldı (💰)
- [ ] "Tamam" > Ana menüye dönüyor

### **Ana Menü > KARAKTER**
- [ ] Avatar gösteriliyor
- [ ] Sol/sağ oklar ile karakter değişiyor
- [ ] 6 renk var (sarı, turuncu, yeşil, mavi, pembe, mor)
- [ ] "Kaydet" butonu çalışıyor

### **Ana Menü > BAŞARILAR**
- [ ] 10 başarı listeleniyor
- [ ] İlerleme çubukları var
- [ ] Henüz hiçbiri açık değil (gri)

### **Ana Menü > ÇOK OYUNCULU**
- [ ] "Oda Oluştur" ve "Odaya Katıl" butonları var
- [ ] Henüz fonksiyonel değil (Firebase gerekli)

### **Ayarlar Butonu (⚙️)**
- [ ] Ayarlar ekranı açılmalı (henüz boş)

### **Ebeveyn Butonu (🔒)**
- [ ] PIN ekranı açılıyor
- [ ] "1234" gir > İstatistikler gösteriliyor
- [ ] PIN değiştirme çalışıyor

---

## 🐛 OLASI SORUNLAR & ÇÖZÜMLER

### ❌ "Gradle sync failed"
```
Çözüm:
1. File > Invalidate Caches > Invalidate and Restart
2. Tekrar dene
```

### ❌ "SDK not found"
```
Çözüm:
1. Tools > SDK Manager
2. Android 13.0 (API 33) yükle
3. Accept > Install
```

### ❌ Emulator açılmıyor
```
Çözüm 1: BIOS'ta Virtualization aç
Çözüm 2: Gerçek cihaz kullan (daha hızlı)
```

### ❌ "App installation failed"
```
Çözüm:
1. Build > Clean Project
2. Build > Rebuild Project
3. Tekrar Run
```

### ❌ Sesler çalmıyor
```
Normal! Emulator ses desteği sınırlı.
Gerçek cihazda test edin.
```

### ❌ "Resource not found" hatası
```
Çözüm:
1. Build > Clean Project
2. Build > Rebuild Project
```

---

## ⚡ HIZLI KLAVYE KISAYOLLARI

| Kısayol | İşlev |
|---------|-------|
| **Shift + F10** | Uygulamayı çalıştır |
| **Ctrl + F9** | Build yap |
| **Alt + Shift + F10** | Run menüsü |
| **Shift + F9** | Debug mod |
| **Ctrl + B** | Build menüsü |

---

## 📊 BEKLENTİ SÜRELERİ

| İşlem | Süre (İlk Kez) | Süre (Sonraki) |
|-------|----------------|----------------|
| Android Studio açılış | ~30 saniye | ~10 saniye |
| Proje yükleme | 2-3 dakika | 30 saniye |
| Gradle Sync | 2-3 dakika | 10-20 saniye |
| Build | 1-2 dakika | 20-30 saniye |
| Emulator açılış | 1-2 dakika | 30 saniye |
| App yükleme | 20-30 saniye | 10 saniye |
| **TOPLAM** | **~10 dakika** | **~2 dakika** |

---

## 🎮 TEST BAŞARILI!

Tüm testler geçtiyse:

```
✅ Oyun tamamen çalışıyor!
✅ Sesler aktif!
✅ Tüm ekranlar fonksiyonel!
✅ Veritabanı kaydediyor!
✅ Play Store'a yüklenebilir!
```

---

## 📞 YARDIM

**Sorun yaşıyorsan:**

1. **Logcat kontrol et:**
   - Alt panelde "Logcat" sekmesi
   - Kırmızı hata mesajlarına bak

2. **Build Output kontrol et:**
   - Alt panelde "Build" sekmesi
   - Hata detaylarını oku

3. **Stack Overflow:**
   - Hata mesajını Google'da ara
   - "Android Studio [hata mesajı]"

---

## 🎉 BAŞARILAR!

Oyununuz test edilmeye hazır!

**ŞİMDİ ANDROID STUDIO'YU AÇ VE OYNA!** 🚀🎮
