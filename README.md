# Mini Katalog Uygulaması

Flutter ve Material Design bileşenleri kullanılarak geliştirilmiş; yerel JSON verisiyle ürün listeleme, arama, kategori filtreleme, ürün detayı görüntüleme ve sepet simülasyonu özelliklerini içeren mobil katalog uygulaması.

## Kullanılan Flutter Sürümü

- **Flutter:** 3.50.2 (channel stable)
- **Dart:** 3.14.2

## Özellikler

- `assets/products.json` üzerinden `Product.fromJson` ile ürün verilerinin yüklenmesi
- Ana sayfada arama çubuğu ve kategori bazlı dinamik filtreleme
- 2 sütunlu `GridView` ile ürün kartları
- Named Routes ve `Route Arguments` kullanılarak Ürün Detayı ekranına veri aktarımı
- Sepete ekleme, adet artırma/azaltma ve sipariş tamamlama simülasyonu

## Çalıştırma Adımları

1. Projeyi klonlayın ve klasöre girin:
   ```bash
   git clone [https://github.com/mazlumkor/mini-katalog-app.git](https://github.com/mazlumkor/mini-katalog-app.git)
   cd mini-katalog-app