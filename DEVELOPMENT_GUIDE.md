# Math Macera - Geliştirme Hızlı Başlangıç

## 🚀 Projeyi Çalıştırma

### Ön Gereksinimler
1. **Android Studio** (Arctic Fox veya üzeri)
2. **JDK 17**
3. **Android SDK 34**

### Kurulum Adımları

#### 1. Projeyi Aç
```bash
# Android Studio'yu aç
# File > Open > OYUN5555 klasörünü seç
```

#### 2. Gradle Sync
Android Studio otomatik olarak Gradle sync yapacak. Eğer yapmazsa:
```
File > Sync Project with Gradle Files
```

#### 3. Firebase Kurulumu (Opsiyonel)
Şimdilik test için gerekli değil, ancak çok oyunculu mod için gerekli:

1. Firebase Console'a git: https://console.firebase.google.com/
2. Yeni proje oluştur
3. Android uygulaması ekle:
   - Package name: `com.mathventure.game`
   - App nickname: Math Macera
   - SHA-1 (opsiyonel şimdilik)
4. `google-services.json` indir
5. `app/` klasörüne kopyala

#### 4. Emulator Oluştur
```
Tools > Device Manager > Create Device
- Phone > Pixel 5
- System Image > Android 13 (API 33)
- Finish
```

#### 5. Uygulamayı Çalıştır
```
Run > Run 'app' (Shift+F10)
```

## 🎨 Eksik Varlıklar

### Ses Dosyaları
Şu dosyaları `app/src/main/res/raw/` klasörüne ekleyin:
- `bg_music_menu.mp3`
- `bg_music_game.mp3`
- `sound_click.mp3`
- `sound_correct.mp3`
- `sound_wrong.mp3`
- `sound_star.mp3`
- `sound_coin.mp3`
- `sound_achievement.mp3`

**Kaynak:** `app/src/main/res/raw/README_SOUNDS.md` dosyasına bakın

### Görseller
Mevcut vector drawable'lar çalışıyor ancak iyileştirilebilir:
- Avatar karakterleri (6 adet) - Mevcut basit
- Şapka görselleri (5 adet) - Henüz yok
- Aksesuar görselleri (5 adet) - Henüz yok

**Detay:** `VISUAL_ASSETS_STATUS.md` dosyasına bakın

## 🧪 Test Senaryoları

### 1. İlk Açılış
- [ ] Splash ekranı gösteriliyor
- [ ] Veritabanı oluşturuluyor
- [ ] Ana menüye geçiş yapılıyor

### 2. Ana Menü
- [ ] Oyuncu bilgileri görünüyor
- [ ] Yıldız ve altın 0 olarak gösteriliyor
- [ ] Tüm butonlar çalışıyor

### 3. Harita Ekranı
- [ ] 12 seviye gösteriliyor
- [ ] İlk seviye açık, diğerleri kilitli
- [ ] Node'lara tıklanabiliyor
- [ ] Geri butonu çalışıyor

### 4. Soru Ekranı
- [ ] Sorular oluşturuluyor
- [ ] Timer çalışıyor
- [ ] Doğru cevap yeşil gösteriliyor
- [ ] Yanlış cevap kırmızı gösteriliyor
- [ ] Sonuç dialogu gösteriliyor
- [ ] Yıldız ve altın kazanılıyor

### 5. Avatar Özelleştirme
- [ ] Mevcut avatar gösteriliyor
- [ ] Ok butonları çalışıyor
- [ ] Avatar değişiyor
- [ ] Kaydet butonu çalışıyor

### 6. Başarımlar
- [ ] 10 başarım listeleniyor
- [ ] İlerleme çubukları gösteriliyor
- [ ] Kilitli/açık durumlar doğru

### 7. Ebeveyn Paneli
- [ ] PIN ekranı geliyor
- [ ] Varsayılan PIN: 1234
- [ ] İstatistikler gösteriliyor
- [ ] PIN değiştirme çalışıyor
- [ ] İlerleme sıfırlama çalışıyor

## 🐛 Bilinen Sorunlar

### 1. Ses Dosyaları Eksik
**Sorun:** Ses dosyaları yoksa oyun sessiz çalışır.
**Çözüm:** `SoundManager` hata vermez, sadece sesi çalmaz.

### 2. Firebase Bağlantısı
**Sorun:** Gerçek `google-services.json` yoksa çok oyunculu çalışmaz.
**Çözüm:** Tek oyunculu mod tamamen çalışır, çok oyunculu mod için Firebase gerekli.

### 3. Avatar Önizleme
**Sorun:** Şapka ve aksesuar görselleri yok.
**Çözüm:** Sadece karakter rengi değişir, şapka/aksesuar henüz görsel olarak gösterilmez.

## 🔧 Yaygın Hatalar ve Çözümleri

### Hata: "google-services.json missing"
**Çözüm 1:** Firebase kurulumu yapın (yukarıda anlatıldı)
**Çözüm 2:** Geçici olarak Firebase bağımlılıklarını devre dışı bırakın:
```gradle
// app/build.gradle dosyasında şu satırları yoruma alın:
// id 'com.google.gms.google-services'
// implementation platform('com.google.firebase:firebase-bom:32.7.0')
```

### Hata: "Room database version conflict"
**Çözüm:** Uygulamayı kaldırıp yeniden kurun:
```bash
adb uninstall com.mathventure.game
```

### Hata: "Resource not found"
**Çözüm:** Clean ve Rebuild yapın:
```
Build > Clean Project
Build > Rebuild Project
```

## 📦 Build Komutları

### Debug APK
```bash
./gradlew assembleDebug
```

### Release APK
```bash
./gradlew assembleRelease
```

### Bundle (AAB)
```bash
./gradlew bundleRelease
```

### Testler
```bash
./gradlew test
```

## 📁 Önemli Dosyalar

### Kod
- `SplashActivity.kt` - Başlangıç ekranı
- `MainActivity.kt` - Ana menü
- `MapActivity.kt` - Harita görünümü
- `QuestionActivity.kt` - Soru-cevap
- `QuestionGenerator.kt` - Soru oluşturma
- `GameDatabase.kt` - Veritabanı

### Layout
- `activity_main.xml` - Ana menü layout
- `activity_map.xml` - Harita layout
- `activity_question.xml` - Soru layout

### Kaynaklar
- `colors.xml` - Renk paleti
- `strings.xml` - Metin kaynakları
- `styles.xml` - Tema stilleri

## 🎯 Geliştirme Öncelikleri

### Hemen Yapılacaklar
1. Ses dosyalarını ekle
2. Firebase kurulumu yap
3. Emulator'da test et

### Kısa Vadede
1. Daha fazla avatar görseli ekle
2. Şapka ve aksesuar görselleri oluştur
3. Harita arkaplanını iyileştir
4. Animasyonlar ekle

### Orta Vadede
1. Çok oyunculu modu tamamla
2. Liderlik tablosu ekle
3. Günlük görevler sistemi
4. Daha fazla seviye

### Uzun Vadede
1. İngilizce dil desteği
2. Tablet optimizasyonu
3. Offline mod iyileştirmeleri
4. Sosyal paylaşım özellikleri

## 📞 Yardım

Sorun yaşarsanız:
1. `README.md` dosyasını okuyun
2. `PLAY_STORE_CHECKLIST.md` kontrol edin
3. Android Studio'nun "Build" sekmesini kontrol edin
4. Stack Overflow'da arayın
5. Firebase dokümantasyonuna bakın

## 🎉 İlk Çalışma

Tebrikler! Uygulamanız çalıştığında:
1. Yeni oyuncu oluşturulacak
2. 10 başarım eklenecek
3. İlk seviye açık olacak
4. Tutorial olmadan keşfedebilirsiniz

**İlk deneme PIN:** 1234 (Ebeveyn paneli için)

Başarılar! 🚀
