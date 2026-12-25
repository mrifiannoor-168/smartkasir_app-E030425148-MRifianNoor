// Model representasi item dalam keranjang belanja kasir POS SmartKasir
import 'produk.dart';

class CartItem {
  // Objek produk ritel yang dipilih dari katalog
  final Produk produk;

  // Jumlah kuantiti belanjaan
  int kuantiti;

  CartItem({required this.produk, this.kuantiti = 1});

  // Getter perhitungan subtotal harga belanja per item (harga jual * jumlah beli)
  double get subtotal => produk.hargaJual * kuantiti;

  // Menambah kuantiti belanja dengan batas maksimal tidak melebihi sisa stok fisik di toko
  bool tambahKuantiti() {
    if (kuantiti < produk.stok) {
      kuantiti++;
      return true;
    }
    return false;
  }

  // Mengurangi kuantiti belanja (minimal 1)
  bool kurangiKuantiti() {
    if (kuantiti > 1) {
      kuantiti--;
      return true;
    }
    return false;
  }
}
