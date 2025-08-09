# Bilimsel Hesap Makinesi Baslatıcı
# PowerShell Script

param(
    [switch]$Yardim,
    [switch]$Temizle,
    [switch]$Kurulum
)

function Show-Help {
    Write-Host @"
Bilimsel Hesap Makinesi Baslatıcı

Kullanım:
    .\baslat.ps1              # Programı başlat
    .\baslat.ps1 -Kurulum      # Sadece kurulum yap
    .\baslat.ps1 -Temizle      # node_modules'ü temizle
    .\baslat.ps1 -Yardim       # Bu yardımı göster

Parametreler:
    -Yardim    : Bu yardım mesajını gösterir
    -Temizle   : node_modules klasörünü siler
    -Kurulum   : Sadece bağımlılıkları yükler

"@ -ForegroundColor Cyan
}

function Show-Header {
    Clear-Host
    Write-Host @"
========================================
        Bilimsel Hesap Makinesi Baslatıcı
            Next.js + TypeScript
========================================
"@ -ForegroundColor Green
}

function Test-NodeJS {
    Write-Host "Node.js kontrol ediliyor..." -ForegroundColor Yellow
    
    # Node.js path'ini ayarla
    $env:PATH += ";C:\Program Files\nodejs"
    
    try {
        $nodeVersion = node --version 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "OK Node.js bulundu: $nodeVersion" -ForegroundColor Green
            return $true
        }
    }
    catch {
        # Hata durumunda
    }
    
    Write-Host "HATA Node.js bulunamadı!" -ForegroundColor Red
    Write-Host "Node.js'i şu adresten indirin: https://nodejs.org/" -ForegroundColor Yellow
    return $false
}

function Test-NPM {
    Write-Host "NPM kontrol ediliyor..." -ForegroundColor Yellow
    
    try {
        $npmVersion = npm --version 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "OK NPM bulundu: $npmVersion" -ForegroundColor Green
            return $true
        }
    }
    catch {
        # Hata durumunda
    }
    
    Write-Host "HATA NPM bulunamadı!" -ForegroundColor Red
    return $false
}

function Install-Dependencies {
    Write-Host "Bağımlılıklar kontrol ediliyor..." -ForegroundColor Yellow
    
    if (-not (Test-Path "node_modules")) {
        Write-Host "Bağımlılıklar yükleniyor..." -ForegroundColor Yellow
        npm install
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "OK Bağımlılıklar başarıyla yüklendi!" -ForegroundColor Green
        } else {
            Write-Host "HATA Bağımlılıklar yüklenemedi!" -ForegroundColor Red
            return $false
        }
    } else {
        Write-Host "OK Bağımlılıklar zaten mevcut!" -ForegroundColor Green
    }
    
    return $true
}

function Clear-Dependencies {
    Write-Host "node_modules temizleniyor..." -ForegroundColor Yellow
    
    if (Test-Path "node_modules") {
        Remove-Item -Recurse -Force "node_modules"
        Write-Host "OK node_modules silindi!" -ForegroundColor Green
    } else {
        Write-Host "node_modules zaten yok!" -ForegroundColor Blue
    }
}

function Start-DevelopmentServer {
    Write-Host "Geliştirme sunucusu başlatılıyor..." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "            Sunucu Başlatıldı!" -ForegroundColor Cyan
    Write-Host "" -ForegroundColor Cyan
    Write-Host "  Tarayıcınızda şu adresi açın:" -ForegroundColor Cyan
    Write-Host "     http://localhost:3000" -ForegroundColor White
    Write-Host "" -ForegroundColor Cyan
    Write-Host "  Klavye kısayolları:" -ForegroundColor Cyan
    Write-Host "     Ctrl+S: Bilimsel mod" -ForegroundColor White
    Write-Host "     Ctrl+T: Sin, Ctrl+C: Cos" -ForegroundColor White
    Write-Host "     Ctrl+L: Log, Ctrl+R: Karekök" -ForegroundColor White
    Write-Host "" -ForegroundColor Cyan
    Write-Host "  Sunucuyu durdurmak için Ctrl+C" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host ""
    
    npm run dev
}

# Ana program
if ($Yardim) {
    Show-Help
    exit
}

if ($Temizle) {
    Show-Header
    Clear-Dependencies
    exit
}

Show-Header

# Node.js ve NPM kontrolü
if (-not (Test-NodeJS)) {
    Read-Host "Devam etmek için bir tuşa basın"
    exit 1
}

if (-not (Test-NPM)) {
    Read-Host "Devam etmek için bir tuşa basın"
    exit 1
}

Write-Host ""

# Kurulum modu
if ($Kurulum) {
    if (Install-Dependencies) {
        Write-Host "OK Kurulum tamamlandı!" -ForegroundColor Green
    } else {
        Write-Host "HATA Kurulum başarısız!" -ForegroundColor Red
        Read-Host "Devam etmek için bir tuşa basın"
        exit 1
    }
    exit
}

# Bağımlılıkları yükle
if (-not (Install-Dependencies)) {
    Read-Host "Devam etmek için bir tuşa basın"
    exit 1
}

Write-Host ""

# Sunucuyu başlat
Start-DevelopmentServer
