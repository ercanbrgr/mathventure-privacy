# 📱 CİHAZ HAZIRLAMA REHBERİ

## 🎯 İKİ SEÇENEK VAR:

### SEÇENEK A: GERÇEK TELEFON (ÖNERİLEN!) ⚡

**Neden önerilen?**
- ✅ Çok daha hızlı
- ✅ Sesler düzgün çalışır
- ✅ Gerçek performans testi
- ✅ Emulator kurmaya gerek yok

**Nasıl Hazırlanır:**

#### 1. Geliştirici Modunu Aç
```
Ayarlar > Telefon Hakkında (veya Sistem Hakkında)
"Yapı Numarası" (Build Number) satırına 7 KEZ TIKLA

Mesaj çıkacak: "Artık bir geliştiriciye dönüştünüz!"
```

#### 2. USB Hata Ayıklamayı Aç
```
Geri dön > Geliştirici Seçenekleri (veya Developer Options)
"USB Hata Ayıklama" (USB Debugging) seçeneğini AÇ
```

#### 3. Telefonu Bağla
```
1. USB kabloyla bilgisayara bağla
2. Telefonda bildirim çıkacak:
   "USB ile bu bilgisayarda hata ayıklamaya izin verilsin mi?"
3. "İzin Ver" veya "Allow" de
4. "Bu bilgisayardan her zaman izin ver" kutusunu işaretle
```

#### 4. Android Studio'da Kontrol Et
```
1. Üstte cihaz seçim menüsüne bak
2. Telefon modelini göreceksin (örn: "Samsung Galaxy S21")
3. Seç ve hazır!
```

---

### SEÇENEK B: EMULATOR OLUŞTUR 🖥️

**Ne zaman kullan?**
- Telefon yoksa
- USB kablosu yoksa
- Test için yeterli

**Nasıl Oluşturulur:**

#### 1. Device Manager'ı Aç
```
Tools > Device Manager
(veya üst sağdaki telefon ikonu)
```

#### 2. Create Device
```
1. "Create Device" butonuna tıkla

2. CATEGORY seç: "Phone"

3. DEVICE seç: "Pixel 5" (önerilen)
   - Boyut: 6.0"
   - Çözünürlük: 1080 x 2340
   > Next
```

#### 3. System Image Seç
```
1. RELEASE NAME: "Tiramisu" (Android 13.0)
   API Level: 33

2. Yanında "Download" varsa:
   - Download'a tıkla
   - İndir (yaklaşık 1 GB)
   - Accept > Next

3. Zaten indirilmişse direkt seç
   > Next
```

#### 4. Yapılandırma
```
AVD Name: Pixel_5_API_33
Startup orientation: Portrait
Graphics: Automatic
RAM: 2048 MB (varsayılan)

> Finish
```

#### 5. Emulator'ı Başlat
```
Device Manager'da oluşturduğun emulator'ü göreceksin
Yanındaki ▶️ (Play) butonuna bas
Açılması 1-2 dakika sürebilir
```

---

## 🔧 SORUN GİDERME:

### "Telefon görünmüyor"

**Çözüm 1:** USB Debugging açık mı kontrol et

**Çözüm 2:** USB kablosunu değiştir (bazı kablolar sadece şarj yapar)

**Çözüm 3:** USB bağlantı modunu değiştir
```
Telefonda bildirimler > USB Dosya Aktarımı (MTP) seç
```

**Çözüm 4:** USB Sürücülerini Yükle
```
Google'da ara: "[Telefon marka/model] USB Drivers"
İndir ve yükle
```

### "Emulator açılmıyor"

**Çözüm 1:** BIOS'ta Virtualization açık mı kontrol et
```
BIOS'a gir (genellikle F2 veya Del tuşu)
Intel VT-x veya AMD-V'yi ENABLE et
```

**Çözüm 2:** Hyper-V'yi kontrol et
```
Windows Özellikler > Hyper-V (kapalı olmalı emulator için)
```

**Çözüm 3:** HAXM yükle
```
Android Studio > SDK Manager > SDK Tools
Intel x86 Emulator Accelerator (HAXM) işaretle ve yükle
```

---

## ⚡ HANGİSİNİ SEÇMELİYİM?

| Özellik | Gerçek Telefon | Emulator |
|---------|----------------|----------|
| Hız | ⚡⚡⚡ Çok hızlı | 🐌 Yavaş |
| Ses | ✅ Mükemmel | ⚠️ Sınırlı |
| Kurulum | ✅ Kolay | ⏳ Uzun |
| Gerçekçilik | ✅ %100 | ⚠️ Yaklaşık |
| İnternet | ✅ Cihazın | ⚠️ PC'nin |

**ÖNERİM:** Telefon varsa mutlaka telefon kullan! 📱

---

## 🎯 SONRAKİ ADIMLAR:

Cihaz hazır olduktan sonra:

1. ✅ Gradle Sync bitmesini bekle
2. 🔨 Build > Clean Project
3. 🔨 Build > Rebuild Project
4. 📱 Cihazı seç (üstten)
5. ▶️ Play butonuna bas!

---

## 💡 İPUCU:

**Birden fazla cihaz varsa:**
- Hepsini görebilirsin
- İstediğini seçip test edebilirsin
- Aynı anda birden fazla cihazda çalıştırabilirsin!

**İyi Testler!** 🚀
