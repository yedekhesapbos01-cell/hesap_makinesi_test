#!/bin/bash

# Bilimsel Hesap Makinesi Başlatıcı
# Linux/Mac Shell Script

# Renk kodları
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Yardım fonksiyonu
show_help() {
    echo -e "${CYAN}Bilimsel Hesap Makinesi Başlatıcı${NC}"
    echo ""
    echo "Kullanım:"
    echo "  ./baslat.sh              # Programı başlat"
    echo "  ./baslat.sh --kurulum    # Sadece kurulum yap"
    echo "  ./baslat.sh --temizle    # node_modules'ü temizle"
    echo "  ./baslat.sh --yardim     # Bu yardımı göster"
    echo ""
    echo "Parametreler:"
    echo "  --yardim    : Bu yardım mesajını gösterir"
    echo "  --temizle   : node_modules klasörünü siler"
    echo "  --kurulum   : Sadece bağımlılıkları yükler"
    echo ""
}

# Başlık göster
show_header() {
    clear
    echo -e "${GREEN}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║                Bilimsel Hesap Makinesi Başlatıcı            ║${NC}"
    echo -e "${GREEN}║                    Next.js + TypeScript                      ║${NC}"
    echo -e "${GREEN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

# Node.js kontrolü
test_nodejs() {
    echo -e "${YELLOW}🔍 Node.js kontrol ediliyor...${NC}"
    
    if command -v node &> /dev/null; then
        NODE_VERSION=$(node --version)
        echo -e "${GREEN}✅ Node.js bulundu: $NODE_VERSION${NC}"
        return 0
    else
        echo -e "${RED}❌ Node.js bulunamadı!${NC}"
        echo -e "${YELLOW}Node.js'i şu adresten indirin: https://nodejs.org/${NC}"
        return 1
    fi
}

# NPM kontrolü
test_npm() {
    echo -e "${YELLOW}🔍 NPM kontrol ediliyor...${NC}"
    
    if command -v npm &> /dev/null; then
        NPM_VERSION=$(npm --version)
        echo -e "${GREEN}✅ NPM bulundu: $NPM_VERSION${NC}"
        return 0
    else
        echo -e "${RED}❌ NPM bulunamadı!${NC}"
        return 1
    fi
}

# Bağımlılıkları yükle
install_dependencies() {
    echo -e "${YELLOW}📦 Bağımlılıklar kontrol ediliyor...${NC}"
    
    if [ ! -d "node_modules" ]; then
        echo -e "${YELLOW}📥 Bağımlılıklar yükleniyor...${NC}"
        npm install
        
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}✅ Bağımlılıklar başarıyla yüklendi!${NC}"
        else
            echo -e "${RED}❌ Bağımlılıklar yüklenemedi!${NC}"
            return 1
        fi
    else
        echo -e "${GREEN}✅ Bağımlılıklar zaten mevcut!${NC}"
    fi
    
    return 0
}

# Bağımlılıkları temizle
clear_dependencies() {
    echo -e "${YELLOW}🧹 node_modules temizleniyor...${NC}"
    
    if [ -d "node_modules" ]; then
        rm -rf node_modules
        echo -e "${GREEN}✅ node_modules silindi!${NC}"
    else
        echo -e "${BLUE}ℹ️  node_modules zaten yok!${NC}"
    fi
}

# Geliştirme sunucusunu başlat
start_development_server() {
    echo -e "${YELLOW}🚀 Geliştirme sunucusu başlatılıyor...${NC}"
    echo ""
    echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║                    Sunucu Başlatıldı!                       ║${NC}"
    echo -e "${CYAN}║                                                              ║${NC}"
    echo -e "${CYAN}║  🌐 Tarayıcınızda şu adresi açın:                           ║${NC}"
    echo -e "${CYAN}║     http://localhost:3000                                   ║${NC}"
    echo -e "${CYAN}║                                                              ║${NC}"
    echo -e "${CYAN}║  ⌨️  Klavye kısayolları:                                    ║${NC}"
    echo -e "${CYAN}║     Ctrl+S: Bilimsel mod                                    ║${NC}"
    echo -e "${CYAN}║     Ctrl+T: Sin, Ctrl+C: Cos                                ║${NC}"
    echo -e "${CYAN}║     Ctrl+L: Log, Ctrl+R: Karekök                            ║${NC}"
    echo -e "${CYAN}║                                                              ║${NC}"
    echo -e "${CYAN}║  ⏹️  Sunucuyu durdurmak için Ctrl+C tuşlarına basın         ║${NC}"
    echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    npm run dev
}

# Ana program
main() {
    # Parametreleri kontrol et
    case "$1" in
        --yardim|--help|-h)
            show_help
            exit 0
            ;;
        --temizle|--clear)
            show_header
            clear_dependencies
            exit 0
            ;;
        --kurulum|--install)
            show_header
            if test_nodejs && test_npm; then
                echo ""
                if install_dependencies; then
                    echo -e "${GREEN}✅ Kurulum tamamlandı!${NC}"
                else
                    echo -e "${RED}❌ Kurulum başarısız!${NC}"
                    exit 1
                fi
            else
                exit 1
            fi
            exit 0
            ;;
        "")
            # Parametre yok, normal başlat
            ;;
        *)
            echo -e "${RED}❌ Bilinmeyen parametre: $1${NC}"
            show_help
            exit 1
            ;;
    esac
    
    show_header
    
    # Node.js ve NPM kontrolü
    if ! test_nodejs; then
        echo ""
        read -p "Devam etmek için Enter tuşuna basın..."
        exit 1
    fi
    
    if ! test_npm; then
        echo ""
        read -p "Devam etmek için Enter tuşuna basın..."
        exit 1
    fi
    
    echo ""
    
    # Bağımlılıkları yükle
    if ! install_dependencies; then
        echo ""
        read -p "Devam etmek için Enter tuşuna basın..."
        exit 1
    fi
    
    echo ""
    
    # Sunucuyu başlat
    start_development_server
}

# Script'i çalıştır
main "$@"
