# Play Store Yayınlama Kontrol Listesi

## 📋 Ön Hazırlık

### 1. Kod Tamamlama
- [x] Tüm temel özellikler implement edildi
- [x] UI/UX tasarımı tamamlandı
- [ ] Ses dosyaları eklendi
- [ ] Gerçek görseller eklendi
- [ ] Test edildi ve bug'lar düzeltildi

### 2. Firebase Kurulumu
- [ ] Firebase Console'da proje oluşturuldu
- [ ] Android uygulaması eklendi
- [ ] Gerçek `google-services.json` indirildi ve yerleştirildi
- [ ] Realtime Database etkinleştirildi
- [ ] Authentication etkinleştirildi (opsiyonel)

### 3. Uygulama Test
- [ ] Emulator'da test edildi
- [ ] Fiziksel cihazda test edildi
- [ ] Tüm Activity'ler çalışıyor
- [ ] Veritabanı işlemleri doğru
- [ ] Sesler çalışıyor
- [ ] Ebeveyn paneli PIN çalışıyor
- [ ] Avatar özelleştirme çalışıyor
- [ ] Sorular doğru oluşturuluyor

## 🔐 Signing ve Build

### 1. Keystore Oluşturma
```bash
keytool -genkey -v -keystore mathventure.keystore -alias mathventure -keyalg RSA -keysize 2048 -validity 10000
```

**ÖNEMLİ:** 
- Şifreyi güvenli bir yere kaydedin!
- Keystore dosyasını yedekleyin!
- Kaybederseniz güncelleyemezsiniz!

### 2. build.gradle Güncelleme
```gradle
android {
    signingConfigs {
        release {
            storeFile file("../mathventure.keystore")
            storePassword "ŞİFRENİZ"
            keyAlias "mathventure"
            keyPassword "ŞİFRENİZ"
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
    }
}
```

### 3. Release Build
```bash
# AAB oluştur (Google Play için önerilen)
./gradlew bundleRelease

# APK oluştur (alternatif)
./gradlew assembleRelease
```

**Dosya Konumu:**
- AAB: `app/build/outputs/bundle/release/app-release.aab`
- APK: `app/build/outputs/apk/release/app-release.apk`

## 🎨 Görsel Materyaller

### 1. Uygulama Simgesi
- [x] 512x512 px PNG
- [ ] Şeffaf olmayan arka plan
- [ ] Kaliteli ve profesyonel

### 2. Öne Çıkan Grafik
- [ ] 1024x500 px
- [ ] JPG veya 24-bit PNG
- [ ] Oyun temasını yansıtan

### 3. Ekran Görüntüleri
Telefon için:
- [ ] En az 2, en fazla 8 ekran görüntüsü
- [ ] 16:9 veya 9:16 oran
- [ ] Önerilen: 1080x1920 px veya 1920x1080 px

Önerilen ekranlar:
- [ ] Ana menü
- [ ] Harita ekranı
- [ ] Soru ekranı
- [ ] Doğru cevap sonucu
- [ ] Avatar özelleştirme
- [ ] Başarımlar

Tablet için (opsiyonel):
- [ ] 7-inç: En az 1
- [ ] 10-inç: En az 1

## 📝 Store Listing

### Temel Bilgiler
```
Uygulama Adı: Math Macera
Kısa Açıklama (80 karakter):
"6-10 yaş çocuklar için eğlenceli matematik macera oyunu! 🎮📚"

Tam Açıklama:
[PLAY_STORE_LISTING.md dosyasından kopyalayın]
```

### Kategori ve Etiketler
- **Kategori:** Eğitim (Education)
- **Alt Kategori:** 5 Yaş ve Altı / 6-8 Yaş
- **Etiketler:** matematik, çocuk, eğitim, dört işlem, oyun

### Dil
- [x] Türkçe (varsayılan)
- [ ] İngilizce (opsiyonel)

### İçerik Derecelendirmesi
- [ ] Anketi doldur
- [ ] Yaş: 3+ (Herkese Uygun)
- [ ] Şiddet: Yok
- [ ] Reklam: Yok

### Fiyatlandırma
- [x] Ücretsiz
- [ ] Uygulama içi satın alma (opsiyonel)
- [ ] Reklamlar (opsiyonel)

### Dağıtım Ülkeleri
- [x] Türkiye
- [ ] Diğer ülkeler (önerilir)

## 📱 Google Play Console

### 1. Hesap Oluşturma
- [ ] Google Play Console'a giriş yap
- [ ] 25$ kayıt ücreti öde
- [ ] Geliştirici profilini tamamla

### 2. Uygulama Oluşturma
1. **"Uygulama Oluştur"** butonuna tıklayın
2. Dil ve isim girin
3. Ücretsiz/Ücretli seçin
4. Bildirimleri kabul edin

### 3. Store Sayfası Kurulumu

#### Dashboard > Mağaza Sunumu
- [ ] Uygulama adı
- [ ] Kısa açıklama
- [ ] Tam açıklama
- [ ] Uygulama simgesi
- [ ] Öne çıkan grafik
- [ ] Ekran görüntüleri

#### Dashboard > Uygulama İçeriği
- [ ] Gizlilik politikası (gerekli!)
- [ ] Reklam içeriği (Hayır)
- [ ] İçerik derecelendirmesi
- [ ] Hedef kitle (6-10 yaş)
- [ ] Haber kategorisi (Hayır)
- [ ] COVID-19 izleme (Hayır)
- [ ] Veri güvenliği formu

### 4. Yayın Kurulumu

#### Üretim Sürümü
1. **Sürüm Oluştur**
2. **AAB dosyasını yükle**
3. **Sürüm notları ekle:**
```
Sürüm 1.0.0
• İlk sürüm
• 12 macera seviyesi
• Dört işlem soruları
• Avatar özelleştirme
• Başarım sistemi
• Ebeveyn paneli
• Çok oyunculu mod
```
4. **"İncelemeye Gönder"**

## 🔒 Gizlilik Politikası

Gerekli! Basit bir gizlilik politikası oluşturun:

**Örnekler:**
- https://app-privacy-policy-generator.firebaseapp.com/
- https://www.termsfeed.com/privacy-policy-generator/

**İçermesi Gerekenler:**
- Hangi verileri topladığınız (hiç toplamıyorsanız belirtin)
- Verilerin nasıl kullanıldığı
- Firebase kullanımı (eğer varsa)
- İletişim bilgileri

**Yayınlama:**
- GitHub Pages (ücretsiz)
- Kendi web siteniz
- Google Sites (ücretsiz)

## ✅ Son Kontroller

### Teknik
- [ ] minSdkVersion uygun (24)
- [ ] targetSdkVersion güncel (34)
- [ ] Tüm izinler AndroidManifest'te
- [ ] ProGuard kuralları ekli
- [ ] AAB imzalı
- [ ] Boyut kontrolü (max 150MB)

### Görsel
- [ ] Tüm görseller kaliteli
- [ ] Ekran görüntüleri güncel
- [ ] Simge profesyonel
- [ ] Hiçbir telif hakkı ihlali yok

### İçerik
- [ ] Açıklamalar dilbilgisi kontrolü yapılmış
- [ ] Anahtar kelimeler eklendi
- [ ] İletişim bilgileri güncel
- [ ] Destek e-postası ekli

### Yasal
- [ ] Gizlilik politikası hazır
- [ ] Kullanım şartları (opsiyonel)
- [ ] Telif hakları temiz
- [ ] Lisanslar kontrol edildi

## 🚀 Yayınlama Süreci

### Adım 1: İncelemeye Gönder
Google, uygulamanızı inceler (1-7 gün)

### Adım 2: İnceleme Beklerken
- [ ] Web sitesi hazırla (opsiyonel)
- [ ] Sosyal medya hesapları oluştur
- [ ] Tanıtım materyalleri hazırla

### Adım 3: Onaylandıktan Sonra
- [ ] Canlı linkini paylaş
- [ ] Arkadaşlardan geri bildirim al
- [ ] Yorumları takip et
- [ ] Güncelleme planı yap

### Adım 4: İlk Kullanıcılar
- [ ] Aile/arkadaşlardan test isteyin
- [ ] İlk yorumları alın
- [ ] Bug raporları toplayın
- [ ] Hızlı düzeltme yapın

## 📊 Yayın Sonrası

### İlk Hafta
- [ ] Günlük istatistikleri kontrol et
- [ ] Crash raporlarını incele
- [ ] Kullanıcı yorumlarına cevap ver
- [ ] Analytics kur (Firebase)

### İlk Ay
- [ ] Performans raporlarını analiz et
- [ ] Kullanıcı geri bildirimleri topla
- [ ] İyileştirme listesi oluştur
- [ ] İlk güncellemeyi planla

### Sürekli
- [ ] Düzenli güncellemeler yap
- [ ] Yeni özellikler ekle
- [ ] Bug'ları düzelt
- [ ] Kullanıcı memnuniyetini artır

## 🆘 Sorun Giderme

### Yaygın Reddedilme Sebepleri
1. **Simge problemi:** 512x512 PNG, kaliteli
2. **Ekran görüntüleri:** Min 2 adet gerekli
3. **Gizlilik politikası:** Mutlaka ekleyin
4. **İçerik derecelendirmesi:** Tam doldurun
5. **Telif ihlali:** Tüm görseller ve sesler yasal olmalı

### Destek
- Play Console Yardım: https://support.google.com/googleplay/android-developer/
- Firebase Docs: https://firebase.google.com/docs
- Stack Overflow: https://stackoverflow.com/questions/tagged/google-play

## 🎉 Tebrikler!

Uygulamanız canlıya alındığında:
1. Linki paylaşın
2. Sosyal medyada duyurun
3. Okullara tanıtın
4. Kullanıcı geri bildirimlerini dinleyin
5. Sürekli geliştirin

**Play Store Linkiniz:**
```
https://play.google.com/store/apps/details?id=com.mathventure.game
```

Good luck! 🚀
