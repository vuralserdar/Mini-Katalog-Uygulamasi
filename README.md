# Mini Katalog Uygulaması

Flutter günlük eğitim raporundaki gereksinimlere göre hazırlanmış temel seviye katalog uygulamasıdır.

## Özellikler

- `GridView` ile iki sütunlu ürün listesi
- `wantapi.com/products.php` üzerinden API verisi
- API başarısız olduğunda `assets/data/products.json` yerel verisine otomatik geçiş
- Ürün arama ve kategori filtreleme
- Named route ve route argument ile ürün detayına geçiş
- Ürün özellikleri ve detay ekranı
- Sepete ekleme, adet artırma/azaltma ve ürün silme
- `ChangeNotifier` ile basit state yönetimi
- Boş sepet ekranı ve demo ödeme bildirimi
- Material 3 tabanlı mobil arayüz

## Kullanılan teknoloji

- Flutter
- Dart
- Varsayılan Flutter Material bileşenleri
- Ekstra çalışma zamanı paketi kullanılmamıştır

## Klasör yapısı

```text
lib/
├── main.dart
├── models/
│   └── product.dart
├── screens/
│   ├── home_screen.dart
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
├── services/
│   └── product_service.dart
├── state/
│   └── cart_controller.dart
└── widgets/
    ├── cart_button.dart
    ├── product_card.dart
    └── product_image.dart
```

## Kurulum

> Proje kaynak kodları hazırdır. Android/iOS platform klasörlerinin kullanılan Flutter sürümüyle üretilmesi için aşağıdaki adım uygulanır.

### Windows

```powershell
setup_project.bat
flutter run
```

### macOS / Linux

```bash
chmod +x setup_project.sh
./setup_project.sh
flutter run
```

Alternatif olarak komutları elle çalıştırabilirsiniz:

```bash
flutter create --platforms=android .
flutter pub get
flutter run
```

Android cihazda API ve ürün görsellerinin yüklenmesi için `android/app/src/main/AndroidManifest.xml` dosyasında aşağıdaki izin bulunmalıdır:

```xml
<uses-permission android:name="android.permission.INTERNET" />
```

## Çalıştırma öncesi kontrol

```bash
flutter doctor
flutter pub get
flutter analyze
flutter test
```

## Veri kaynağı

- API: `https://wantapi.com/products.php`
- Banner: `https://wantapi.com/assets/banner.png`
- Yerel yedek veri: `assets/data/products.json`

Bu kaynaklar eğitim ve demo amaçlıdır; gerçek ödeme veya e-ticaret altyapısı bulunmaz.

## Teslim için yapılacaklar

1. Projeyi Android Emulator veya fiziksel Android cihazda çalıştırın.
2. Ana sayfa, ürün detayı, dolu sepet ve boş sepet ekranlarının görüntülerini alın.
3. Görselleri `screenshots/` klasörüne ekleyin.
4. Projeyi public bir GitHub repository olarak paylaşın.

## Proje sürümü

- Proje: `1.0.0+1`
- Dart SDK kısıtı: `>=3.3.0 <4.0.0`
- Flutter: Dart 3.3 veya üzerini destekleyen kararlı bir Flutter sürümü
