// ignore_for_file: avoid_print

// SEBELUM: 9 baris import model satu per satu
// import 'models/produk.dart';          // Pertemuan 2, 3, 5
// import 'models/item_transaksi.dart';  // Pertemuan 4
// import 'models/transaksi.dart';       // Pertemuan 4
// import 'models/keranjang.dart';       // Pertemuan 4, 5, 6
// import 'models/kasir.dart';           // Pertemuan 4, 6
// import 'models/ProdukBiasa.dart';     // Pertemuan 5 (Jembatan sementara)
// import 'models/diskon_mixin.dart';    // Pertemuan 6
// import 'models/produk_makanan.dart';  // Pertemuan 6, 7
// import 'models/produk_minuman.dart';  // Pertemuan 6, 7

// SESUDAH (PERTEMUAN 9 - 10): Satu import barrel file
// import 'package:intl/intl.dart'; // Pertemuan 9 (Dikomentari //)
import 'models/models.dart';

// // T adalah 'placeholder tipe' -- ditentukan saat class ini dipakai.
// class Kotak<T> {
//   final T isi;
//   Kotak(this.isi);
//
//   void tampilkan() => print('Isi kotak: $isi (tipe: $T)');
// }

void main() {
  // PERTEMUAN 1: Variabel Dasar Dart
  // String namaProduk = 'Nasi Goreng';
  // String kategori = 'Makanan Berat';
  // double harga = 15000;
  // int stok = 20;
  // bool tersedia = stok > 0;
  //
  // print('Nama: $namaProduk');
  // print('Kategori: $kategori');
  // print('Harga: Rp$harga');
  // print('Stok: $stok');
  // print('Tersedia: $tersedia');

  // PERTEMUAN 2: Class Produk: Constructor & Named Constructor
  // final nasiGoreng = Produk.restok(
  //   'MKN001',
  //   'Nasi Goreng',
  //   'Makanan Berat',
  //   15000,
  //   20,
  // );
  // final esTeh = Produk.baru(
  //   'MNM001',
  //   'Es Teh Manis',
  //   'Minuman Dingin',
  //   5000,
  // );
  //
  // print(
  //   '${nasiGoreng.nama}: stok ${nasiGoreng.stok}, tersedia: ${nasiGoreng.tersedia}',
  // );
  // print('${esTeh.nama}: stok ${esTeh.stok}, tersedia: ${esTeh.tersedia}');
  //
  // // Bonus Pertemuan 2: Mengenal Generics
  // final kotakProduk = Kotak<Produk>(
  //   Produk.baru('X', 'Contoh', 'Test', 1000),
  // );
  // final kotakAngka = Kotak<int>(42);
  // kotakProduk.tampilkan(); // Isi kotak: Produk (tipe: Produk)
  // kotakAngka.tampilkan();  // Isi kotak: 42 (tipe: int)


  // PERTEMUAN 3: Method Fleksibel: Positional, Named, Optional 

  // final nasiGoreng = Produk.restok(
  //   'MKN001',
  //   'Nasi Goreng',
  //   'Makanan Berat',
  //   15000,
  //   20,
  // );
  //
  // print(nasiGoreng.tampilkanInfo('Menu: '));
  // nasiGoreng.tambahStok(5, 'kiriman pagi');
  // nasiGoreng.aturDiskon(persen: 10, alasan: 'promo akhir pekan');
  // print(nasiGoreng.cetakStruk());


  // PERTEMUAN 4: Hubungan Antar Objek & Collections 

  // final nasiGoreng = Produk.restok(
  //   'MKN001',
  //   'Nasi Goreng',
  //   'Makanan Berat',
  //   15000,
  //   20,
  // );
  // final esTeh = Produk.restok(
  //   'MNM001',
  //   'Es Teh Manis',
  //   'Minuman Dingin',
  //   5000,
  //   30,
  // );
  // final keranjang = Keranjang()
  //   ..tambah(nasiGoreng, jumlah: 2)
  //   ..tambah(esTeh)
  //   ..tambah(esTeh); // produk sama: jumlah naik
  //
  // final transaksi = Kasir('Kasir 1').layani(keranjang);
  // print(transaksi.items.length); // 2
  // print(transaksi.totalHarga);   // 40000.0
  // print(keranjang.isi.length);   // 0
  // print(nasiGoreng.nama);        // Nasi Goreng
  //
  // // Uji Coba Set di lib/main.dart
  // final kategoriUnik = <String>{};
  // kategoriUnik.add('Makanan Berat');
  // kategoriUnik.add('Minuman Dingin');
  // kategoriUnik.add('Makanan Berat'); // duplikat, akan diabaikan
  // print(kategoriUnik); // hanya 2 elemen


  // PERTEMUAN 5: Abstraksi & Enkapsulasi 

  // // Coba Sendiri: Buktikan Abstraksi Bekerja
  // // final p = Produk('X', 'Test', 'Test', 1000, 1); // akan MERAH — error! (Abstract classes can't be instantiated)
  //
  // // Uji dengan jembatan sementara ProdukBiasa & Enkapsulasi:
  // final nasiGoreng = ProdukBiasa.restok(
  //   'MKN001',
  //   'Nasi Goreng',
  //   'Makanan Berat',
  //   15000,
  //   20,
  // );
  // // nasiGoreng._harga = -100; // Error compile: field private tidak terlihat dari luar file
  // // nasiGoreng.harga = -100;  // Error runtime: ArgumentError('Harga tidak boleh negatif')
  // nasiGoreng.harga = 12000;
  // print('Harga baru: Rp${nasiGoreng.harga}');


  // PERTEMUAN 6: Inheritance & Mixin 

  // final nasiGoreng = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 20);
  // final esTeh = ProdukMinuman.restok(
  //   'MNM001',
  //   'Es Teh Manis',
  //   5000,
  //   30,
  //   dingin: true,
  // );
  // final keranjang = Keranjang()
  //   ..tambah(nasiGoreng, jumlah: 2)
  //   ..tambah(esTeh)
  //   ..tambah(esTeh);
  //
  // final transaksi = Kasir('Kasir 1').layani(keranjang);
  // print(transaksi.items.length); // 2
  // print(transaksi.totalHarga);   // 40000.0
  // print(nasiGoreng.kategori);    // Makanan
  // print(esTeh.kategori);         // Minuman
  //
  // // Uji Mixin BisaDiskon lewat ProdukPromo (Cek Diri Sendiri Pertemuan 6):
  // final ayamPromo = ProdukPromo(
  //   'MKN002',
  //   'Ayam Goreng',
  //   'Makanan',
  //   20000,
  //   10,
  //   persenPromo: 10,
  // );
  // print('Harga promo ${ayamPromo.nama}: Rp${ayamPromo.hargaPromo}'); // 18000.0


  // PERTEMUAN 7: Polimorfisme & Implicit Interface

  // final List<Produk> katalog = [
  //   ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 10),
  //   ProdukMinuman.restok('MNM001', 'Es Teh Manis', 5000, 20),
  // ];
  //
  // // Loop yang SAMA, method yang SAMA namanya, tapi hasil BEDA per jenis produk.
  // for (final produk in katalog) {
  //   print('${produk.nama}: pajak Rp${produk.hitungPajak()}');
  // }

  // PERTEMUAN 8: UTS - Checkpoint Model Domain (Evaluasi Pertemuan 1-7)
  // Tidak ada fitur baru di Pertemuan 8; fokus evaluasi fondasi OOP.

  // PERTEMUAN 9: Dart Libraries (Barrel File) & Package intl (Dikomentari //)
  // final rupiah = NumberFormat.currency(
  //   locale: 'id_ID',
  //   symbol: 'Rp',
  //   decimalDigits: 0,
  // );
  // final nasi = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 10);
  // print('${nasi.nama}: ${rupiah.format(nasi.harga)}');
  // print(rupiah.format(1250000));

  // PERTEMUAN 10: Exception Handling & Null Safety (AKTIF)
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);

  // Langkah 4: Null Safety Nyata (?, ?., ??)
  print('Waktu restok awal: ${produk.waktuRestockTerakhir}'); // null
  print('Catatan awal: ${produk.catatan ?? 'Belum ada catatan'}');
  print('Panjang catatan awal: ${produk.catatan?.length ?? 0}');

  // Langkah 3a: Tangkap Custom Exception (Kasus Checkout Gagal: jumlah melebihi stok)
  final keranjangGagal = Keranjang()
    ..tambah(produk, jumlah: 5); // sengaja melebihi stok

  try {
    final transaksi = keranjangGagal.checkout();
    print('Checkout berhasil: ${transaksi.idTransaksi}');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.pesan}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses checkout (kasus gagal) selesai diproses.'); // selalu jalan
  }

  // Langkah 3b: Kasus Checkout Berhasil (jumlah = 1)
  final keranjangBerhasil = Keranjang()..tambah(produk, jumlah: 1);

  try {
    final transaksi = keranjangBerhasil.checkout();
    print('Checkout berhasil: ${transaksi.idTransaksi} (sisa stok: ${produk.stok})');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.pesan}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses checkout (kasus berhasil) selesai diproses.'); // selalu jalan
  }

  // Uji tambahStok mengisi field nullable (waktuRestockTerakhir & catatan)
  produk.tambahStok(5, 'Kiriman pagi dari dapur');
  print('Waktu restok setelah tambahStok: ${produk.waktuRestockTerakhir}');
  print('Catatan terbaru: ${produk.catatan ?? 'Belum ada catatan'}');
}
