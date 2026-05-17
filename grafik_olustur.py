from PIL import Image, ImageDraw, ImageFont
import os

# Çıktı klasörü
output_dir = r"C:\Users\yapic\OneDrive\Belgeler\verdent-projects\.worktrees\OYUN5555\play_store_grafikler"
os.makedirs(output_dir, exist_ok=True)

# 1. UYGULAMA SİMGESİ (512x512)
print("🎨 Uygulama simgesi oluşturuluyor...")
icon = Image.new('RGB', (512, 512), color='#4CAF50')  # Yeşil arka plan
draw = ImageDraw.Draw(icon)
try:
    font = ImageFont.truetype("arial.ttf", 180)
except:
    font = ImageFont.load_default()
draw.text((256, 256), "MM", fill='white', font=font, anchor='mm')
icon_path = os.path.join(output_dir, "app_icon_512x512.png")
icon.save(icon_path)
print(f"✅ Simge kaydedildi: {icon_path}")

# 2. EKRAN GÖRÜNTÜSÜ 1 (1080x1920 - Ana Menü)
print("\n📱 Ekran görüntüsü 1 oluşturuluyor...")
screenshot1 = Image.new('RGB', (1080, 1920), color='#2196F3')  # Mavi
draw1 = ImageDraw.Draw(screenshot1)
try:
    font_title = ImageFont.truetype("arial.ttf", 80)
    font_subtitle = ImageFont.truetype("arial.ttf", 40)
except:
    font_title = font_subtitle = ImageFont.load_default()
draw1.text((540, 400), "Math Macera", fill='white', font=font_title, anchor='mm')
draw1.text((540, 500), "Ana Menü", fill='white', font=font_subtitle, anchor='mm')
draw1.text((540, 1000), "🎮 OYNA", fill='white', font=font_subtitle, anchor='mm')
draw1.text((540, 1100), "👤 KARAKTER", fill='white', font=font_subtitle, anchor='mm')
draw1.text((540, 1200), "🏆 BAŞARILAR", fill='white', font=font_subtitle, anchor='mm')
screen1_path = os.path.join(output_dir, "screenshot_1_1080x1920.png")
screenshot1.save(screen1_path)
print(f"✅ Ekran görüntüsü 1 kaydedildi: {screen1_path}")

# 3. EKRAN GÖRÜNTÜSÜ 2 (1080x1920 - Soru Ekranı)
print("\n📱 Ekran görüntüsü 2 oluşturuluyor...")
screenshot2 = Image.new('RGB', (1080, 1920), color='#FF9800')  # Turuncu
draw2 = ImageDraw.Draw(screenshot2)
draw2.text((540, 400), "Math Macera", fill='white', font=font_title, anchor='mm')
draw2.text((540, 500), "Soru Ekranı", fill='white', font=font_subtitle, anchor='mm')
draw2.text((540, 800), "3 + 5 = ?", fill='white', font=font_title, anchor='mm')
draw2.text((270, 1000), "7", fill='white', font=font_subtitle, anchor='mm')
draw2.text((810, 1000), "8", fill='white', font=font_subtitle, anchor='mm')
draw2.text((270, 1150), "9", fill='white', font=font_subtitle, anchor='mm')
draw2.text((810, 1150), "6", fill='white', font=font_subtitle, anchor='mm')
screen2_path = os.path.join(output_dir, "screenshot_2_1080x1920.png")
screenshot2.save(screen2_path)
print(f"✅ Ekran görüntüsü 2 kaydedildi: {screen2_path}")

# 4. ÖZELLİK GRAFİĞİ (1024x500 - Opsiyonel)
print("\n🖼️  Özellik grafiği oluşturuluyor...")
feature = Image.new('RGB', (1024, 500), color='#9C27B0')  # Mor
draw_feat = ImageDraw.Draw(feature)
draw_feat.text((512, 200), "Math Macera", fill='white', font=font_title, anchor='mm')
draw_feat.text((512, 300), "6-10 Yaş İçin Matematik Oyunu", fill='white', font=font_subtitle, anchor='mm')
feature_path = os.path.join(output_dir, "feature_graphic_1024x500.png")
feature.save(feature_path)
print(f"✅ Özellik grafiği kaydedildi: {feature_path}")

print("\n" + "="*50)
print("🎉 TÜM GRAFİKLER HAZIR!")
print("="*50)
print(f"\nKlasor: {output_dir}")
print("\nDosyalar:")
print("  1. app_icon_512x512.png (Uygulama simgesi)")
print("  2. screenshot_1_1080x1920.png (Ekran görüntüsü 1)")
print("  3. screenshot_2_1080x1920.png (Ekran görüntüsü 2)")
print("  4. feature_graphic_1024x500.png (Özellik grafiği)")
print("\nBu dosyaları Play Console'a yükleyebilirsin!")
print("\n💡 SONRA: Oyunu telefonda çalıştırıp gerçek screenshot'larla değiştir!")
