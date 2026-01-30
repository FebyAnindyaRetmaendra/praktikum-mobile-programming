import 'dart:io';

void main() {
  print("Nama : Febry Anindya R\nNim : 32602300095\n");
  print('=== SELEKSI BEASISWA TALENTA ===');

  stdout.write('Masukkan Nilai Rata-rata (0-100): ');
  int nilaiRata2 = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

  stdout.write('Masukkan Pendapatan Orang Tua (Rp): ');
  int pendapatanOrtu = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;

  stdout.write('Apakah punya prestasi? (y/n): ');
  String inputPrestasi = stdin.readLineSync()?.toLowerCase() ?? 'n';
  bool punyaPrestasi = (inputPrestasi == 'y');

  String tingkatPrestasi = "";
  if (punyaPrestasi) {
    stdout.write('Tingkat Prestasi (kota/provinsi/nasional): ');
    tingkatPrestasi = stdin.readLineSync()?.toLowerCase() ?? "";
  }

  String status = "";
  String alasan = "";

  if (nilaiRata2 >= 85) {
    if (punyaPrestasi &&
        (tingkatPrestasi == 'provinsi' || tingkatPrestasi == 'nasional')) {
      status = "Diterima Penuh";
      alasan =
          "Nilai memenuhi standar & memiliki prestasi tingkat $tingkatPrestasi.";
    }
    else if (pendapatanOrtu < 5000000 ||
        (punyaPrestasi && tingkatPrestasi == 'kota')) {
      status = "Diterima Parsial";
      if (pendapatanOrtu < 5000000) {
        alasan =
            "Nilai memenuhi standar & pendapatan orang tua di bawah Rp 5 juta.";
      } else {
        alasan = "Nilai memenuhi standar & memiliki prestasi tingkat kota.";
      }
    }
    
    else {
      status = "Tidak Diterima";
      alasan =
          "Nilai cukup, namun pendapatan tinggi & tidak ada prestasi yang memadai.";
    }
  } else {
    status = "Tidak Diterima";
    alasan = "Nilai rata-rata ($nilaiRata2) tidak mencapai batas minimum 85.";
  }

  print('\n----------------------------------');
  print('KEPUTUSAN JURI');
  print('----------------------------------');
  print('Status Akhir : $status');
  print('Alasan       : $alasan');
  print('----------------------------------');
}
