# Bilimsel Hesap Makinesi

Next.js ile geliştirilmiş gelişmiş bilimsel hesap makinesi uygulaması.

## Özellikler

- 🎨 Modern ve responsive tasarım
- 🌙 Karanlık/Aydınlık tema desteği
- 📱 Mobil uyumlu arayüz
- ⚡ Hızlı ve doğru hesaplamalar
- 🎯 Tıklayarak ve klavye ile kullanım
- 🔢 Temel matematik işlemleri (+, -, ×, ÷, ^)
- 📊 Yüzde hesaplama
- ➕/➖ Pozitif/negatif değiştirme
- 🔬 Bilimsel fonksiyonlar (sin, cos, tan, log, ln, exp)
- 📐 Trigonometrik hesaplamalar (DEG/RAD)
- 🧮 Karekök, kare, küp, faktöriyel
- 💾 Bellek fonksiyonları (MC, MR, M+, M-)
- 🎹 Klavye kısayolları desteği
- π ve e sabitleri

## Teknolojiler

- **Next.js 14** - React framework
- **TypeScript** - Tip güvenliği
- **Tailwind CSS** - Modern CSS framework
- **React Hooks** - State yönetimi

## Kurulum

### Otomatik Başlatma (Önerilen)

Projeyi kolayca başlatmak için hazır script dosyaları:

#### Windows
```cmd
# .bat dosyası ile
baslat.bat

# PowerShell ile
.\baslat.ps1
```

#### Linux/Mac
```bash
# Shell script ile
./baslat.sh

# Çalıştırma izni verme (ilk kez)
chmod +x baslat.sh
```

### Manuel Kurulum

1. Projeyi klonlayın:
```bash
git clone <repository-url>
cd hesap-makinesi
```

2. Bağımlılıkları yükleyin:
```bash
npm install
```

3. Geliştirme sunucusunu başlatın:
```bash
npm run dev
```

4. Tarayıcınızda [http://localhost:3000](http://localhost:3000) adresini açın.

## Kullanım

### Temel İşlemler
- **Sayılar**: 0-9 tuşlarına tıklayarak veya klavyeden girerek sayı girin
- **İşlemler**: +, -, ×, ÷, ^ tuşlarına tıklayarak veya klavyeden girerek işlem seçin
- **Eşittir**: = tuşuna tıklayarak veya Enter tuşuna basarak sonucu görün
- **Temizle**: AC tuşuna tıklayarak veya Escape tuşuna basarak her şeyi sıfırlayın
- **Yüzde**: % tuşuna tıklayarak veya klavyeden % tuşuna basarak yüzde hesaplayın
- **Pozitif/Negatif**: ± tuşuna tıklayarak işareti değiştirin

### Bilimsel Fonksiyonlar
- **Trigonometrik**: sin, cos, tan (DEG/RAD modunda)
- **Logaritma**: log (10 tabanında), ln (doğal logaritma)
- **Üstel**: exp (e^x)
- **Kök ve Kuvvet**: √ (karekök), x² (kare), x³ (küp), x^y (üs alma)
- **Faktöriyel**: n! (faktöriyel hesaplama)
- **Sabitler**: π (pi), e (Euler sayısı)

### Bellek Fonksiyonları
- **MC**: Belleği temizle
- **MR**: Bellekten oku
- **M+**: Belleğe ekle
- **M-**: Bellekten çıkar

### Klavye Kısayolları
- **Sayılar**: 0-9
- **İşlemler**: +, -, *, /, x
- **Enter/=**: Hesapla
- **Escape**: Temizle
- **Backspace**: Sil
- **Ctrl+S**: Bilimsel mod değiştir
- **Ctrl+T**: Sin
- **Ctrl+C**: Cos
- **Ctrl+L**: Log
- **Ctrl+R**: Karekök
- **Ctrl+Q**: Kare
- **Ctrl+P**: Pi (π)
- **Ctrl+E**: Euler (e)

## Başlatma Dosyaları

### Windows (.bat)
- ✅ Node.js ve NPM otomatik kontrolü
- ✅ Path ayarları otomatik yapılır
- ✅ Bağımlılıklar otomatik yüklenir
- ✅ Hata durumunda bilgilendirme
- ✅ Renkli konsol çıktısı

### PowerShell (.ps1)
- ✅ Gelişmiş parametre desteği
- ✅ Renkli ve güzel arayüz
- ✅ Kurulum, temizleme modları
- ✅ Detaylı hata yönetimi
- ✅ Yardım sistemi

### Linux/Mac (.sh)
- ✅ Cross-platform uyumlu
- ✅ Renkli terminal çıktısı
- ✅ Parametre desteği
- ✅ Otomatik izin kontrolü

### Kullanım Örnekleri
```bash
# Normal başlatma
./baslat.sh
baslat.bat
.\baslat.ps1

# Sadece kurulum
./baslat.sh --kurulum
.\baslat.ps1 -Kurulum

# Temizleme
./baslat.sh --temizle
.\baslat.ps1 -Temizle

# Yardım
./baslat.sh --yardim
.\baslat.ps1 -Yardim
```

## Proje Yapısı

```
src/
├── app/
│   ├── globals.css
│   ├── layout.tsx
│   └── page.tsx
└── components/
    └── Calculator.tsx

# Başlatma dosyaları
baslat.bat      # Windows batch
baslat.ps1      # PowerShell
baslat.sh       # Linux/Mac shell
```

## Dağıtım

Projeyi production'a dağıtmak için:

```bash
npm run build
npm start
```

## Lisans

MIT License
