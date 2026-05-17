import requests

file_path = r"C:\Users\yapic\OneDrive\Belgeler\verdent-projects\.worktrees\OYUN5555\privacy_policy.html"

with open(file_path, 'r', encoding='utf-8') as f:
    content = f.read()

try:
    response = requests.post('https://file.io', files={'file': ('privacy_policy.html', content, 'text/html')})
    data = response.json()
    
    if data.get('success'):
        print("\n✅ BAŞARILI! URL:")
        print(data['link'])
        print("\nBu URL'i Play Console'a ekle!")
    else:
        print("❌ Hata:", data.get('message', 'Bilinmeyen hata'))
except Exception as e:
    print("❌ Hata:", str(e))
