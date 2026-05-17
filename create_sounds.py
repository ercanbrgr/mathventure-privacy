import os
import wave
import struct
import math

raw_path = "app/src/main/res/raw"
os.makedirs(raw_path, exist_ok=True)

def create_beep(filename, frequency=440, duration=0.3, volume=0.5):
    """Basit bir bip sesi oluştur"""
    sample_rate = 44100
    num_samples = int(sample_rate * duration)
    
    wav_file = wave.open(os.path.join(raw_path, filename), 'w')
    wav_file.setparams((1, 2, sample_rate, num_samples, 'NONE', 'not compressed'))
    
    for i in range(num_samples):
        value = int(32767.0 * volume * math.sin(2.0 * math.pi * frequency * i / sample_rate))
        data = struct.pack('<h', value)
        wav_file.writeframes(data)
    
    wav_file.close()
    print(f"✓ {filename} oluşturuldu")

def create_chord(filename, frequencies, duration=0.5, volume=0.3):
    """Birden fazla frekansın karışımı (akor)"""
    sample_rate = 44100
    num_samples = int(sample_rate * duration)
    
    wav_file = wave.open(os.path.join(raw_path, filename), 'w')
    wav_file.setparams((1, 2, sample_rate, num_samples, 'NONE', 'not compressed'))
    
    for i in range(num_samples):
        value = 0
        for freq in frequencies:
            value += math.sin(2.0 * math.pi * freq * i / sample_rate)
        value = int(32767.0 * volume * value / len(frequencies))
        
        # Fade out effect
        if i > num_samples * 0.8:
            fade = 1.0 - (i - num_samples * 0.8) / (num_samples * 0.2)
            value = int(value * fade)
        
        data = struct.pack('<h', value)
        wav_file.writeframes(data)
    
    wav_file.close()
    print(f"✓ {filename} oluşturuldu")

def create_melody(filename, notes, duration=2.0, volume=0.2):
    """Basit bir melodi"""
    sample_rate = 44100
    note_duration = duration / len(notes)
    num_samples = int(sample_rate * duration)
    
    wav_file = wave.open(os.path.join(raw_path, filename), 'w')
    wav_file.setparams((1, 2, sample_rate, num_samples, 'NONE', 'not compressed'))
    
    for note_idx, freq in enumerate(notes):
        note_samples = int(sample_rate * note_duration)
        for i in range(note_samples):
            t = i / sample_rate
            value = int(32767.0 * volume * math.sin(2.0 * math.pi * freq * t))
            
            # Smooth transition between notes
            if i < note_samples * 0.1:
                value = int(value * (i / (note_samples * 0.1)))
            elif i > note_samples * 0.9:
                value = int(value * ((note_samples - i) / (note_samples * 0.1)))
            
            data = struct.pack('<h', value)
            wav_file.writeframes(data)
    
    wav_file.close()
    print(f"✓ {filename} oluşturuldu")

print("\n=== Math Macera - Ses Dosyaları Oluşturuluyor ===\n")

# Ses efektleri
create_beep("sound_click.mp3", frequency=800, duration=0.1, volume=0.3)
create_chord("sound_correct.mp3", [523, 659, 784], duration=0.6, volume=0.4)  # C-E-G (Do majör)
create_beep("sound_wrong.mp3", frequency=200, duration=0.4, volume=0.4)
create_chord("sound_star.mp3", [659, 784, 988], duration=0.8, volume=0.4)  # E-G-B
create_beep("sound_coin.mp3", frequency=1000, duration=0.3, volume=0.4)
create_chord("sound_achievement.mp3", [523, 659, 784, 988], duration=1.2, volume=0.4)

# Basit melodiler (arka plan müziği yerine)
menu_notes = [523, 587, 659, 523, 587, 659, 784, 659, 587, 523]  # Do-Re-Mi pattern
create_melody("bg_music_menu.mp3", menu_notes, duration=3.0, volume=0.2)

game_notes = [659, 659, 784, 988, 880, 784, 659, 523, 587, 659]  # Daha hareketli
create_melody("bg_music_game.mp3", game_notes, duration=3.0, volume=0.2)

print("\n=== Tamamlandı! ===")
print("✓ 8 ses dosyası oluşturuldu")
print(f"✓ Konum: {raw_path}")
print("\nNot: Bunlar basit placeholder seslerdir.")
print("Profesyonel ses dosyaları için:")
print("  1. sound_downloader.html dosyasını kullanın")
print("  2. Veya https://mixkit.co adresinden manuel indirin")
print("\nŞimdi Android Studio'da:")
print("  Build > Clean Project")
print("  Build > Rebuild Project")
print("  Run 'app'\n")
