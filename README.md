# Math Macera - Matematik Oyunu

6-10 yaş çocuklar için eğlenceli dört işlem matematik oyunu.

## Özellikler

### 🎮 Oyun Mekanikleri
- **Harita Tabanlı Macera**: Karakterinizle harita üzerinde ilerleyin
- **Dört İşlem**: Toplama, çıkarma, çarpma, bölme soruları
- **Zorluk Seviyeleri**: Kolay, orta, zor seviyeler
- **12 Farklı Seviye**: Her biri benzersiz zorluklarla

### 🎨 Kişiselleştirme
- **Avatar Özelleştirme**: Karakter, şapka ve aksesuar seçenekleri
- **6 Farklı Karakter Görünümü**
- **5 Şapka ve 5 Aksesuar Seçeneği**
- **Altınlarla Öğeler Satın Alma**

### 🏆 Başarım Sistemi
- **10 Farklı Başarı**: İlerlemenizi takip edin
- **Yıldız ve Altın Ödülleri**: Her seviyede kazanın
- **İlerleme Çubuğu**: Başarılara ne kadar yakın olduğunuzu görün

### 👨‍👩‍👧 Ebeveyn Paneli
- **PIN Koruması**: 4 haneli güvenli erişim
- **İstatistik Takibi**: 
  - Toplam çözülen sorular
  - Doğru cevap oranı
  - Toplam oyun süresi
  - Mevcut seviye
- **İlerleme Sıfırlama**: Yeni başlangıç imkanı

### 🎵 Ses ve Müzik
- **Arka Plan Müziği**: Oyun boyunca keyifli müzik
- **Ses Efektleri**:
  - Doğru cevap sesi
  - Yanlış cevap sesi
  - Yıldız toplama sesi
  - Altın kazanma sesi
  - Başarı açma sesi
  - Tıklama sesleri

### 🤝 Çok Oyunculu Mod
- **Oda Oluşturma**: Arkadaşlarınızla özel oda
- **Odaya Katılma**: Diğer oyunculara katılın
- **Yarış Modu**: Kim daha hızlı çözecek?
- **Firebase Entegrasyonu**: Gerçek zamanlı senkronizasyon

## Teknik Detaylar

### Mimari
- **MVVM Mimarisi**: Temiz ve bakımı kolay kod
- **Room Database**: Yerel veri saklama
- **Kotlin Coroutines**: Asenkron işlemler
- **LiveData & Flow**: Reaktif veri akışı

### Kullanılan Teknolojiler
- Kotlin
- Android SDK 24+
- Room Database
- Firebase Realtime Database
- Firebase Authentication
- Material Design Components
- Lottie Animations
- Coroutines & Flow

## Kurulum

### Gereksinimler
- Android Studio Arctic Fox veya üzeri
- JDK 17
- Android SDK 34
- Gradle 8.2

### Adımlar

1. Projeyi klonlayın veya indirin

2. Android Studio'da açın

3. Firebase yapılandırması:
   - Firebase Console'da yeni proje oluşturun
   - Android uygulaması ekleyin (package name: com.mathventure.game)
   - google-services.json dosyasını indirin
   - app/ klasörüne yerleştirin

4. Gradle Sync yapın

5. Uygulamayı çalıştırın

## Google Play Store'a Yükleme

### 1. Signed APK Oluşturma

#### a. Keystore Oluşturma
```bash
keytool -genkey -v -keystore mathventure.keystore -alias mathventure -keyalg RSA -keysize 2048 -validity 10000
```

#### b. Build.gradle Güncelleme
```gradle
android {
    signingConfigs {
        release {
            storeFile file("mathventure.keystore")
            storePassword "şifreniz"
            keyAlias "mathventure"
            keyPassword "şifreniz"
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
    }
}
```

#### c. Release APK/AAB Oluşturma
```bash
# APK için
./gradlew assembleRelease

# AAB (Google Play için önerilen) için
./gradlew bundleRelease
```

### 2. Google Play Console

1. **Hesap Oluşturun**
   - Google Play Console'a giriş yapın
   - 25$ tek seferlik kayıt ücreti ödeyin

2. **Uygulama Oluşturun**
   - "Uygulama oluştur" butonuna tıklayın
   - Uygulama adı: "Math Macera"
   - Varsayılan dil: Türkçe
   - Kategori: Eğitim / Aile

3. **Mağaza Bilgilerini Doldurun**
   - Kısa açıklama (80 karakter)
   - Uzun açıklama (4000 karakter)
   - Ekran görüntüleri (telefon: 2-8 adet, tablet: isteğe bağlı)
   - Öne çıkan grafik (1024x500 px)
   - Uygulama simgesi (512x512 px)

4. **İçerik Derecelendirmesi**
   - Anketi doldurun
   - Yaş: 6-10 arası çocuklar için uygun

5. **Fiyatlandırma**
   - Ücretsiz seçin
   - Ülkeleri seçin (Türkiye ve diğer ülkeler)

6. **APK/AAB Yükleme**
   - "Üretim" sekmesine gidin
   - "Yeni sürüm oluştur"
   - AAB dosyanızı yükleyin
   - Sürüm notları ekleyin

7. **İnceleme Gönderin**
   - Tüm gerekli alanları doldurun
   - "İncelemeye gönder" butonuna tıklayın
   - Google incelemesi 1-7 gün sürebilir

## Oyun Akışı

1. **Splash Screen**: Oyun başlarken
2. **Ana Menü**: Oyun seçenekleri
3. **Harita Ekranı**: Seviyeleri gösterir
4. **Soru Ekranı**: Matematik soruları
5. **Sonuç Ekranı**: Yıldız ve altın kazancı

## Geliştirme Notları

### Yapılacaklar (İyileştirmeler)
- [ ] Ses dosyalarını ekleyin (res/raw/)
- [ ] Avatar görselleri ekleyin (res/drawable/)
- [ ] Harita arkaplan görseli ekleyin
- [ ] Animasyonları iyileştirin
- [ ] Çok oyunculu modu Firebase ile entegre edin
- [ ] Liderlik tablosu ekleyin
- [ ] Günlük görev sistemi ekleyin
- [ ] Daha fazla seviye ekleyin

### Test Edilmesi Gerekenler
- [ ] Room Database işlemleri
- [ ] Soru üretimi algoritması
- [ ] Harita node seçimi
- [ ] Başarım kilitleri
- [ ] Ebeveyn PIN sistemi
- [ ] Çok oyunculu senkronizasyon

## Lisans

Bu proje eğitim amaçlı oluşturulmuştur.

## İletişim

Sorularınız için: [E-posta adresiniz]
