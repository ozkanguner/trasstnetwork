# NetworkInfoApp

NetworkInfoApp, iOS cihazlarında ağ bilgilerini görüntülemek için geliştirilmiş basit bir SwiftUI uygulamasıdır.

## Özellikler

- **Public IP Adresi**: Cihazın internet üzerindeki genel IP adresini gösterir
- **Wi-Fi IP Adresi**: Cihazın yerel ağdaki Wi-Fi IP adresini gösterir
- **Yenileme**: Manuel olarak ağ bilgilerini güncelleme
- **Modern UI**: SwiftUI ile geliştirilmiş temiz ve kullanıcı dostu arayüz

## Teknik Detaylar

- **Platform**: iOS 15.0+
- **Dil**: Swift
- **Framework**: SwiftUI
- **Bundle Identifier**: com.mycompany.networkinfo
- **Minimum iOS Sürümü**: 15.0

## Kurulum ve Build

### Gereksinimler

- Xcode 15.0 veya üzeri
- iOS 15.0+ SDK
- macOS (Xcode sadece macOS'ta çalışır)

### Build Adımları

1. Projeyi Xcode'da açın:
   ```
   NetworkInfoApp.xcodeproj
   ```

2. Geliştirici hesabınızı seçin (Signing & Capabilities sekmesinde)

3. Hedef cihazı seçin (Simulator veya gerçek cihaz)

4. Build edin (⌘+B) veya Run edin (⌘+R)

### Gerçek Cihazda Test

**ÖNEMLİ**: Bu uygulama ağ bilgilerini almak için gerçek iOS cihaz gerektirir. Simulator'da:
- Public IP adresi çalışır
- Wi-Fi IP adresi doğru sonuç vermez

Gerçek cihazda test etmek için:
1. iOS cihazınızı Mac'e bağlayın
2. Xcode'da cihazı hedef olarak seçin
3. Geliştirici hesabınızla imzalayın
4. Cihazda çalıştırın

## Proje Yapısı

```
NetworkInfoApp/
├── NetworkInfoApp.swift      # Ana uygulama giriş noktası
├── ContentView.swift         # Ana UI ve veri gösterimi
├── NetworkHelper.swift       # Ağ bilgilerini alan yardımcı sınıf
├── Info.plist               # Uygulama ayarları
├── Assets.xcassets/         # Uygulama varlıkları
└── Preview Content/         # SwiftUI önizleme dosyaları
```

## Kullanılan API'ler

- **Public IP**: https://api.ipify.org?format=text
- **Wi-Fi IP**: getifaddrs() sistem fonksiyonu (en0 interface)

## Lisans

Bu proje eğitim amaçlı geliştirilmiştir.

## Katkıda Bulunma

1. Projeyi fork edin
2. Feature branch oluşturun (`git checkout -b feature/AmazingFeature`)
3. Değişikliklerinizi commit edin (`git commit -m 'Add some AmazingFeature'`)
4. Branch'inizi push edin (`git push origin feature/AmazingFeature`)
5. Pull Request oluşturun

## İletişim

Sorularınız için GitHub Issues kullanabilirsiniz.
