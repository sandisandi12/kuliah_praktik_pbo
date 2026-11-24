// PERTEMUAN 4: Agregasi + Collections (List & Map)
import 'produk.dart';
import 'transaksi.dart';

class Keranjang {
  final List<Produk> isi = [];
  final Map<String, int> jumlahPerProduk = {};

  // Latihan Refaktor Enkapsulasi Pertemuan 5 (Opsional - Slide Pertemuan 5):
  // final List<Produk> _isi = [];
  // final Map<String, int> _jumlahPerProduk = {};
  // List<Produk> get isi => List.unmodifiable(_isi);
  // Map<String, int> get jumlahPerProduk => Map.unmodifiable(_jumlahPerProduk);

  void tambah(Produk produk, {int jumlah = 1}) {
    if (!jumlahPerProduk.containsKey(produk.kode)) {
      isi.add(produk);
      jumlahPerProduk[produk.kode] = jumlah;
    } else {
      jumlahPerProduk[produk.kode] = jumlahPerProduk[produk.kode]! + jumlah;
    }
  }

  void kosongkan() {
    isi.clear(); // Produk TIDAK ikut terhapus dari katalog, hanya referensinya di sini yang dilepas
    jumlahPerProduk.clear();
  }

  Transaksi checkout() {
    final transaksi =
        Transaksi('TRX${DateTime.now().millisecondsSinceEpoch}');
    for (final produk in isi) {
      transaksi.tambahItem(
        produk,
        jumlahPerProduk[produk.kode] ?? 0,
      );
    }
    kosongkan();
    return transaksi;
  }
}
