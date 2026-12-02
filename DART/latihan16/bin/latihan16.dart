import 'buku.dart';
import 'jurnal_ilmiah.dart';
import 'koleksi_perpustakaan.dart';
import 'dapat_dicetak.dart';
void main() {
  Buku buku1 = Buku('BK-001', 'Dasar Pemrograman Dart', 2024, 'Rina Wijaya', 280);
  Buku buku2 = Buku.saku('BK-002', 'Catatan Algoritma', 2025, 'Budi Santoso');
  JurnalIlmiah jurnal1 = JurnalIlmiah.edisipertama('JR-001', 'Penerapan Ai di Kampus', 2026, 'Jurnal Teknologi Informasi');


  print('Judul awal buku1: ${buku1.judul}');
  buku1.judul = 'Dasar Pemrograman Dart (Edisi Revisi)';
  print('judul baru buku1: ${buku1.judul}');
  buku1.judul = '';

  List<KoleksiPerpustakaan> daftarKoleksi = [buku1, buku2, jurnal1];
  print('\nRingkasan Koleksi : ');
  for (var item in daftarKoleksi) {
    item.ringkasanInfo();
  }


  print('\nCetak Label :');
  List<DapatDicetak> itemDapatDicetak = [buku1, jurnal1];
  for (var cetak in itemDapatDicetak) {
    cetak.cetakLabel();
  }

  print('\nProses Peminjaman & Pengembalian :');
  buku1.pinjam('Andi Pratama');
  buku1.pinjam('Siti Aminah');
  buku1.kembalikan();
  buku1.pinjam('Siti Aminah');
}
