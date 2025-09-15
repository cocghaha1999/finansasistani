# 🔥 Firebase Deployment Rehberi

## 📋 Öngereksinimler Kurulumu

### Adım 1: Node.js Kurulumu
1. https://nodejs.org/en/ adresine gidin
2. "LTS" (Long Term Support) versiyonunu indirin
3. İndirilen .msi dosyasını çalıştırın
4. Kurulum tamamlandıktan sonra PowerShell'i yeniden açın

### Adım 2: Firebase CLI Kurulumu
PowerShell'de şu komutu çalıştırın:
```powershell
npm install -g firebase-tools
```

### Adım 3: Firebase Login
```powershell
firebase login
```

### Adım 4: Firebase Proje İnisiyalizasyonu
```powershell
firebase init hosting
```

### Adım 5: Deploy
```powershell
firebase deploy
```

## 🎯 Beklenen Sonuç
- Canlı URL alacaksınız (örn: https://finansasistani-12345.web.app)
- Bu URL'yi herkesle paylaşabilirsiniz
- Uygulamanız 7/24 online olacak

## ⚠️ Önemli Notlar
- Firebase hesabınız Google hesabınızla aynı olmalı
- Proje adını unutmayın
- Domain adını not alın
