# Mini Katalog

Flutter ile geliştirilmiş, yerel JSON verisinden ürünleri listeleyen basit bir mobil katalog uygulaması. Ürün arama, fiyata göre sıralama, ürün detaylarını görüntüleme ve stok kontrollü sepet simülasyonu sunar.

## GitHub Repository

https://github.com/KaanGurek/mini-katalog

Teslim belgesindeki **GitHub repository URL** alanına yukarıdaki adresi yapıştırabilirsiniz.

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

## Demo ve Veri Bilgisi

> Bu proje eğitim ve test amaçlı bir demonstrasyondur. Ürünler yerel JSON test verilerinden yüklenir. Sepet yalnızca uygulama içi simülasyondur; gerçek sipariş, ödeme veya finansal işlem yapılmaz ve ödeme bilgisi alınmaz.

## Çalıştırma

Flutter SDK ve Android emülatörü veya fiziksel Android cihaz gereklidir.

```bash
flutter pub get
flutter run
```

VS Code'da bir Android emülatörü veya bağlı fiziksel cihaz seçip projeyi çalıştırabilirsiniz.

## Ekran Görüntüleri

<table>
  <tr>
    <td align="center"><img src="screenshots/01-catalog-home.png" width="160" alt="Ana katalog"><br><strong>Ana katalog</strong><br>Ürün listesi, arama ve stok.</td>
    <td align="center"><img src="screenshots/02-cart-add.png" width="160" alt="Sepete ekleme"><br><strong>Sepete ekleme</strong><br>Sepet rozeti ve güncellenen stok.</td>
    <td align="center"><img src="screenshots/03-shopping-cart.png" width="160" alt="Sepet"><br><strong>Sepet</strong><br>Adet kontrolleri ve toplam tutar.</td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/04-price-ascending.png" width="160" alt="Artan fiyat sıralaması"><br><strong>Fiyat: artan</strong><br>En düşük fiyattan başlayarak.</td>
    <td align="center"><img src="screenshots/05-price-descending.png" width="160" alt="Azalan fiyat sıralaması"><br><strong>Fiyat: azalan</strong><br>En yüksek fiyattan başlayarak.</td>
    <td align="center"><img src="screenshots/06-product-detail.png" width="160" alt="Ürün detay"><br><strong>Ürün detayı</strong><br>Açıklama, fiyat ve stok bilgisi.</td>
  </tr>
</table>
