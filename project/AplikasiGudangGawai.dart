import 'dart:io';

void main() {
  print("Nama : Febry Anindya R");
  print("NIM  : 32602300095");
  print("--------------------------------");

  // Data gudang
  Map<String, Map<String, dynamic>> gudang = {
    "B01": {"nama": "Laptop", "stok": 10, "harga": 7500000},
    "B02": {"nama": "Smartphone", "stok": 15, "harga": 3500000},
    "B03": {"nama": "Tablet", "stok": 5, "harga": 2500000},
    "B04": {"nama": "Headset", "stok": 20, "harga": 150000},
  };

  bool jalan = true;

  while (jalan) {
    print("\n=== APLIKASI GUDANG GAWAI ===");
    print("1. Cari Barang");
    print("2. Update Stok");
    print("3. Daftar Barang Mahal (>200k)");
    print("4. Cetak Semua Data");
    print("5. Keluar");

    stdout.write("Pilih menu: ");
    int menu = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

    switch (menu) {
      // ===================== MENU 1 =====================
      case 1:
        stdout.write("Masukkan Kode Barang: ");
        String kode = stdin.readLineSync()?.toUpperCase() ?? "";

        if (gudang.containsKey(kode)) {
          var b = gudang[kode]!;
          print("\nDetail Barang:");
          print("Nama  : ${b['nama']}");
          print("Stok  : ${b['stok']}");
          print("Harga : Rp ${b['harga']}");
        } else {
          print("Barang tidak ditemukan.");
        }
        break;

      // ===================== MENU 2 =====================
      case 2:
        stdout.write("Masukkan Kode Barang: ");
        String kode = stdin.readLineSync()?.toUpperCase() ?? "";

        if (gudang.containsKey(kode)) {
          stdout.write("Masukkan stok baru: ");
          int stokBaru = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
          gudang[kode]!['stok'] = stokBaru;
          print("Stok berhasil diperbarui.");
        } else {
          print("Barang tidak ditemukan.");
        }
        break;

      // ===================== MENU 3 =====================
      case 3:
        print("\nDaftar Barang Mahal (>200k):");
        bool ada = false;
        gudang.forEach((kode, b) {
          if (b['harga'] > 200000) {
            ada = true;
            print("$kode - ${b['nama']} | Rp ${b['harga']} | Stok: ${b['stok']}");
          }
        });
        if (!ada) print("Tidak ada barang mahal.");
        break;

      // ===================== MENU 4 =====================
      case 4:
        print("\nSEMUA DATA BARANG:");
        gudang.forEach((kode, b) {
          print(
              "$kode | ${b['nama']} | Stok: ${b['stok']} | Harga: Rp ${b['harga']}");
        });
        break;

      // ===================== MENU 5 =====================
      case 5:
        print("Terima kasih. Program selesai.");
        jalan = false;
        break;

      // ===================== DEFAULT =====================
      default:
        print("Menu tidak valid!");
    }
  }
}
