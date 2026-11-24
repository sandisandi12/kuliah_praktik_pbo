
// PERTEMUAN 6: Mixin (with BisaDiskon)

import 'produk_makanan.dart';
// import 'produk_minuman.dart';

mixin BisaDiskon {
  double terapkanDiskon(double harga, double persenDiskon) =>
      harga - (harga * persenDiskon / 100);
}

// extends (satu induk) + with (kemampuan tambahan) digabung dalam satu class
class ProdukPromo extends ProdukMakanan with BisaDiskon {
  double persenPromo;

  ProdukPromo(
    super.kode,
    super.nama,
    super.kategori,
    super.harga,
    super.stok, {
    required this.persenPromo,
  });

  double get hargaPromo => terapkanDiskon(harga, persenPromo);
}

// Tantangan Kelompok Pertemuan 6 (Dikomentari //):
// class ProdukMinumanPromo extends ProdukMinuman with BisaDiskon {
//   double persenPromo;
//
//   ProdukMinumanPromo(
//     super.kode,
//     super.nama,
//     super.kategori,
//     super.harga,
//     super.stok, {
//     super.dingin = false,
//     required this.persenPromo,
//   });
//
//   double get hargaPromo => terapkanDiskon(harga, persenPromo);
// }
