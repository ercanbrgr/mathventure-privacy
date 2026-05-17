# Ses Dosyaları Rehberi

Bu klasöre ses dosyalarınızı eklemeniz gerekiyor.

## Gerekli Ses Dosyaları

### 1. Müzik Dosyaları (Arka Plan Müziği)
- **bg_music_menu.mp3** - Ana menü müziği (loop, 2-3 dakika)
- **bg_music_game.mp3** - Oyun içi müzik (loop, upbeat, 2-3 dakika)
- **bg_music_map.mp3** - Harita ekranı müziği (loop, macera teması, 2-3 dakika)

**Öneriler:**
- Format: MP3 veya OGG
- Bitrate: 128-192 kbps
- Ses seviyesi: -6 dB to -12 dB (normalizasyon)
- Karakter: Neşeli, çocuk dostu, enerji verici

### 2. Ses Efektleri
- **sound_click.mp3** - Buton tıklama sesi (~0.2s)
- **sound_correct.mp3** - Doğru cevap sesi (~1s, kutlama)
- **sound_wrong.mp3** - Yanlış cevap sesi (~0.5s, nazik)
- **sound_star.mp3** - Yıldız kazanma sesi (~0.8s)
- **sound_coin.mp3** - Altın kazanma sesi (~0.5s)
- **sound_achievement.mp3** - Başarı kilidi açma (~1.5s, epik)

**Öneriler:**
- Format: MP3 veya OGG
- Bitrate: 96-128 kbps
- Ses seviyesi: Normalize edilmiş
- Kısa ve net olmalı

## Ücretsiz Ses Kaynakları

### Müzik:
1. **YouTube Audio Library** (https://www.youtube.com/audiolibrary)
   - Telif hakkı olmayan müzikler
   - Genre: Children, Happy, Adventure

2. **Incompetech** (https://incompetech.com/music/royalty-free/)
   - Kevin MacLeod'un müzikleri
   - CC lisanslı

3. **FreePD** (https://freepd.com/)
   - Public domain müzikler

### Ses Efektleri:
1. **Freesound.org** (https://freesound.org/)
   - Geniş ses efekti kütüphanesi
   - CC lisanslı

2. **ZapSplat** (https://www.zapsplat.com/)
   - Ücretsiz ses efektleri

3. **Mixkit** (https://mixkit.co/free-sound-effects/)
   - Ücretsiz ve kaliteli efektler

## Dosya Ekleme Adımları

1. Ses dosyalarını indirin
2. Gerekirse düzenleyin (Audacity kullanabilirsiniz)
3. Bu klasöre kopyalayın: `app/src/main/res/raw/`
4. Dosya isimleri küçük harf ve alt çizgi kullanmalı
5. Android Studio'da Rebuild Project yapın

## Kod Entegrasyonu

SoundManager.kt dosyası bu sesleri kullanmak için hazır:

```kotlin
// Müzik çalma
soundManager.playBackgroundMusic(R.raw.bg_music_menu, loop = true)

// Ses efekti çalma
soundManager.playSound(SoundManager.SOUND_CLICK)
soundManager.playSound(SoundManager.SOUND_CORRECT)
soundManager.playSound(SoundManager.SOUND_WRONG)
soundManager.playSound(SoundManager.SOUND_STAR)
soundManager.playSound(SoundManager.SOUND_COIN)
soundManager.playSound(SoundManager.SOUND_ACHIEVEMENT)
```

## Test Etme

Ses dosyalarını ekledikten sonra:
1. Android Studio'da Clean Project
2. Rebuild Project
3. Uygulamayı çalıştırın
4. Ayarlardan ses açık olduğundan emin olun
5. Her ekranda ses kontrolü yapın

## Performans İpuçları

- Dosya boyutlarını küçük tutun (her müzik max 3MB, efekt max 100KB)
- Gereksiz yüksek kalite kullanmayın
- OGG formatı MP3'ten daha verimli olabilir
- Çok fazla ses aynı anda çalmamasına dikkat edin

## Yasal Uyarı

Kullandığınız tüm ses dosyalarının:
- Telif hakkı olmadığından
- Veya gerekli lisansa sahip olduğunuzdan
- Ticari kullanıma uygun olduğundan
emin olun!

## Placeholder Sesler (Geliştirme Aşaması)

Geliştirme sırasında ses olmadan test yapabilirsiniz. SoundManager sınıfı ses dosyası bulamadığında hata vermez, sadece sesi çalmaz.

Ancak gerçek ses deneyimi için mutlaka gerçek ses dosyaları eklemelisiniz.
