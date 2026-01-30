import 'dart:io';

void main() {
  print("Nama : Febry Anindya R\n Nim : 32602300095\n");
  print('=== APLIKASI KURIR KITA ===');
  print('Layanan Tersedia:');
  print('[S] Same Day');
  print('[E] Express');
  print('[R] Reguler');
  print('[H] Hemat');
  print('---------------------------');

  stdout.write('Masukkan Kode Layanan (S/E/R/H): ');
  String input = stdin.readLineSync()?.toUpperCase() ?? '';
  String kode = input.isNotEmpty ? input[0] : '';

  String namaLayanan = '';
  String estimasi = '';
  int biaya = 0;
  bool kodeValid = true;

  switch (kode) {
    case 'S':
      namaLayanan = 'Same Day';
      estimasi = 'Tiba hari ini';
      biaya = 25000;
      break;
    case 'E':
      namaLayanan = 'Express';
      estimasi = '1-2 Hari';
      biaya = 15000;
      break;
    case 'R':
      namaLayanan = 'Reguler';
      estimasi = '2-4 Hari';
      biaya = 8000;
      break;
    case 'H':
      namaLayanan = 'Hemat';
      estimasi = '3-7 Hari';
      biaya = 0; // Gratis ongkir tambahan
      break;
    default:
      kodeValid = false;
      print('\n[Error] Kode layanan "$kode" tidak dikenali.');
  }

  if (kodeValid) {
    print('\n--- Rincian Pesanan ---');
    print('Layanan        : $namaLayanan');
    print('Estimasi Waktu : $estimasi');
    print('Biaya Tambahan : Rp $biaya');
    print('-----------------------');
  }
}
