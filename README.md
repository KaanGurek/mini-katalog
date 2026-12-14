# Mini Katalog

Flutter ile geliştirilmiş, yerel JSON verisinden ürünleri listeleyen basit bir mobil katalog uygulaması. Ürün arama, fiyata göre sıralama, ürün detaylarını görüntüleme ve stok kontrollü sepet simülasyonu sunar.

## Kullanılan Teknolojiler

- Flutter 3.50.1
- Dart 3.14.0
- Material 3
- Yerel JSON ve uygulama asset'leri
- Ek Flutter paketi kullanılmamıştır.

## Özellikler

- Ürünleri `GridView` ile listeleme
- Ürün adına göre arama ve fiyata göre artan/azalan sıralama
- Ürün detay sayfasına `Navigator` ve route arguments ile geçiş
- Sepete ekleme, stok kontrolü, adet artırma/azaltma ve ürün kaldırma
- Sepet toplamını hesaplama

## Çalıştırma

Flutter SDK ve Android emülatörü veya fiziksel Android cihaz gereklidir.

```bash
flutter pub get
flutter run
```

VS Code'da bir Android emülatörü veya bağlı fiziksel cihaz seçip projeyi çalıştırabilirsiniz.

## Ekran Görüntüleri

### Ana ekran

Ürün kataloğu, stok bilgileri, arama alanı ve varsayılan sıralama.

![Ana katalog ekranı](screenshots/01-catalog-home.png)

### Sepete ürün ekleme

Ürün sepete eklendikten sonra sepet rozeti ve güncellenen stok bilgisi.

![Sepete ürün ekleme](screenshots/02-cart-add.png)

### Sepet

Sepetteki ürünler, adet kontrolleri ve toplam tutar.

![Sepet ekranı](screenshots/03-shopping-cart.png)

### Fiyata göre artan sıralama

Ürünlerin en düşük fiyattan en yüksek fiyata sıralanması.

![Artan fiyat sıralaması](screenshots/04-price-ascending.png)

### Fiyata göre azalan sıralama

Ürünlerin en yüksek fiyattan en düşük fiyata sıralanması.

![Azalan fiyat sıralaması](screenshots/05-price-descending.png)
