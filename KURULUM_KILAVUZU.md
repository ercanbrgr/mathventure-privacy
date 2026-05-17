# BRGR REÇETE SİSTEMİ - KURULUM KILAVUZU

## 📋 YAPILACAKLAR LİSTESİ

### 1. SQL Veritabanı Kurulumu ✅
**Dosya:** `COMPLETE_DATABASE_SETUP.sql`

**Adımlar:**
1. Supabase.com → Proje Seç
2. SQL Editor aç
3. Dosyayı aç ve tüm içeriği kopyala
4. Supabase'e yapıştır
5. RUN tuşuna bas
6. ✅ Success mesajını bekle

---

### 2. Proje Dosyalarını Güncelle

#### A) `src/lib/supabase.ts`
**Dosya:** `supabase-types-ADD.ts`

Dosyanın **EN SONUNA** ekle:
```typescript
// Bu satırdan sonrasını ekle
export interface Recipe { ... }
export interface RecipeIngredient { ... }
export interface ConsumptionLog { ... }
```

---

#### B) `src/components/RecipeManager.tsx` - YENİ DOSYA
**Dosya:** `RecipeManager.tsx`

`src/components/` klasörüne **YENİ DOSYA** oluştur:
- Dosya adı: `RecipeManager.tsx`
- İçeriği tamamını kopyala-yapıştır

---

#### C) `src/components/QuickSale.tsx` - GÜNCELLE
**Dosya:** `QuickSale-UPDATE.tsx`

**2 yer güncellenecek:**

1. **processRecipeConsumption fonksiyonunu ekle** (handleSale'den ÖNCE)
2. **handleSale fonksiyonunu güncelle** (mevcut fonksiyonu değiştir)

Önemli: `await processRecipeConsumption(sale.id, item.id, item.quantity);` satırını eklemeyi unutma!

---

#### D) `src/components/Reports.tsx` - GÜNCELLE
**Dosya:** `Reports-ConsumptionReport-ADD.tsx`

**4 yer güncellenecek:**

1. **State ekle** (component başında)
   ```typescript
   const [consumptionDate, setConsumptionDate] = useState(...);
   const [consumptionData, setConsumptionData] = useState([]);
   ```

2. **fetchConsumptionReport fonksiyonunu ekle**

3. **useEffect'e ekle**
   ```typescript
   fetchConsumptionReport();
   ```

4. **Tab butonunu ekle** ("Günlük Sarf")

5. **Tab içeriğini ekle** (consumption tablosu)

---

#### E) `src/App.tsx` - GÜNCELLE
**Dosya:** `App-UPDATE.txt`

**3 yer güncellenecek:**

1. **Import ekle** (dosya başında)
   ```typescript
   import RecipeManager from './components/RecipeManager';
   import { ..., ChefHat } from 'lucide-react';
   ```

2. **Route ekle** (switch/case içinde)
   ```typescript
   case 'recipes':
     return <RecipeManager />;
   ```

3. **Menü butonu ekle** (sidebar'da)
   ```tsx
   <button onClick={() => setCurrentView('recipes')}>
     <ChefHat /> Reçeteler
   </button>
   ```

---

## 🚀 KULLANIM

### Adım 1: Ham Madde Tanımlama
1. **Stok Yönetimi**'ne git
2. Ham maddeleri ekle (ekmek, et, marul, vs.)
3. Her ham madde için:
   - "Ham Madde" checkbox'ını işaretle ✓
   - Birim seç (gr, kg, adet, vs.)
   - Stok miktarını gir

### Adım 2: Reçete Oluşturma
1. **Reçeteler** menüsüne git
2. "Yeni Reçete" butonuna tıkla
3. Bitmiş ürünü seç (örn: Mini Et Burger)
4. Reçete adı yaz
5. "Reçeteyi Kaydet" butonuna tıkla
6. Şimdi malzeme ekle:
   - Ham madde seç (örn: Ekmek 80gr)
   - Miktar yaz (örn: 1)
   - Birim seç (adet)
   - "Malzeme Ekle" tıkla
7. Tüm malzemeleri ekle

### Adım 3: Satış Yap
1. **Hızlı Satış**'a git
2. Ürünleri sepete ekle
3. **Ödemeyi Tamamla**
4. ✨ **Otomatik olur:**
   - Bitmiş ürün stoku düşer
   - Ham madde stokları düşer (reçeteye göre)
   - Sarf kaydı oluşur

### Adım 4: Rapor Kontrol
1. **Raporlar** → **Günlük Sarf** sekmesi
2. Tarih seç
3. Tabloda gör:
   - Hangi ham maddeden ne kadar kullanıldı
   - Maliyet ne kadar
   - Kalan stok
   - Fire yüzdesi

---

## ⚠️ HATA ÇÖZÜM

### "ürünler ilişkisi mevcut değil"
→ SQL dosyasını çalıştırmadınız. Adım 1'i tekrar edin.

### "Recipe undefined"
→ supabase.ts'e type tanımları eklemediniz.

### Reçete menüsü görünmüyor
→ App.tsx güncellemelerini yapmadınız.

### Satışta stok düşmüyor
→ QuickSale.tsx güncellemesini doğru yapmadınız.

### Sarf raporu boş
→ Önce reçete tanımlayın, sonra satış yapın.

---

## 📝 ÖNEMLİ NOTLAR

1. **Önce SQL** - SQL dosyası çalıştırılmadan hiçbir şey çalışmaz!
2. **Sırayla** - Kurulum adımlarını sırayla yapın
3. **Yedek** - Değişiklik yapmadan önce dosyaları yedekleyin
4. **Test** - Her adımdan sonra test edin

---

## ✅ BİTTİ!

Artık ekmek ve diğer ham maddelerin stoğu **otomatik düşecek**!

Fire analizi **otomatik hesaplanacak**!

Sorun yaşarsanız:
1. Konsolu kontrol edin (F12)
2. Supabase loglarına bakın
3. Her dosyanın doğru güncellendiğinden emin olun
