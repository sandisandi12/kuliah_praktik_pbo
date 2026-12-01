// PERTEMUAN 4: Agregasi + Collections (List & Map)
// + PERTEMUAN 10: Validasi & Custom Exception di checkout()
import 'exceptions.dart';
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
      jumlahPerProduk[produk.kode] =
          (jumlahPerProduk[produk.kode] ?? 0) + jumlah;
    }
  }

  void kosongkan() {
    isi.clear(); // Produk TIDAK ikut terhapus dari katalog, hanya referensinya di sini yang dilepas
    jumlahPerProduk.clear();
  }

  // PERTEMUAN 4 (Dikomentari // karena diupdate dengan validasi di Pertemuan 10):
  // Transaksi checkout() {
  //   final transaksi =
  //       Transaksi('TRX${DateTime.now().millisecondsSinceEpoch}');
  //   for (final produk in isi) {
  //     transaksi.tambahItem(
  //       produk,
  //       jumlahPerProduk[produk.kode] ?? 0,
  //     );
  //   }
  //   kosongkan();
  //   return transaksi;
  // }

  // PERTEMUAN 10: Validasi keranjang kosong & stok cukup sebelum checkout
  Transaksi checkout() {
    if (isi.isEmpty) {
      throw KeranjangKosongException(
        'Keranjang masih kosong, tidak bisa checkout',
      );
    }
    for (final produk in isi) {
      final jumlah = jumlahPerProduk[produk.kode] ?? 0;
      if (jumlah > produk.stok) {
        throw StokTidakCukupException('Stok ${produk.nama} tidak cukup');
      }
    }
    final transaksi =
        Transaksi('TRX${DateTime.now().millisecondsSinceEpoch}');
    for (final produk in isi) {
      final jumlah = jumlahPerProduk[produk.kode] ?? 0;
      produk.kurangiStok(jumlah);
      transaksi.tambahItem(produk, jumlah);
    }
    kosongkan();
    return transaksi;
  }
}
