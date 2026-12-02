import 'koleksi_perpustakaan.dart';
import 'dapat_dipinjam.dart';
import 'dapat_dicetak.dart';

class Buku extends KoleksiPerpustakaan with DapatDipinjam implements DapatDicetak {
  String? penulis;
  int? jumlahHalaman;

  Buku(super._kodeKoleksi, super._judul, super._tahunTerbit, this.penulis, this.jumlahHalaman);
  Buku.saku(super._kodeKoleksi, super._judul, super._tahunTerbit, this.penulis, [this.jumlahHalaman = 120]);

  @override
  void ringkasanInfo() {
    print("Kode Koleksi   : ${super.kodeKoleksi}");
    print("Judul Buku     : ${super.judul}");
    print("Tahun Terbit   : ${super.tahunTerbit}");
    print("Penulis        : $penulis");
    print("Jumlah Halaman : $jumlahHalaman");
  }
  
  @override
  void cetakLabel() {
    print('Buku');
    print(super.kodeKoleksi);
    print(super.judul);
    print(super.tahunTerbit);
  }
}