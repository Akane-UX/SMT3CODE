import 'koleksi_perpustakaan.dart';
import 'dapat_dicetak.dart';

class JurnalIlmiah extends KoleksiPerpustakaan implements DapatDicetak{
  String? namaJurnal;
  int? volume;

  JurnalIlmiah(super._kodeKoleksi, super._judul, super._tahunTerbit, this.namaJurnal, this.volume);
  JurnalIlmiah.edisipertama(super._kodeKoleksi, super._judul, super._tahunTerbit, this.namaJurnal, [this.volume = 1]);

  @override
  void ringkasanInfo() {
    print("Kode Koleksi : ${super.kodeKoleksi}");
    print("Judul Jurnal : ${super.judul}");
    print("Tahun Terbit : ${super.tahunTerbit}");
    print("Nama Jurnal  : $namaJurnal");
    print("Volume       : $volume");
  }
  @override
  void cetakLabel() {
    print('Jurnal');
    print(super.kodeKoleksi);
    print(super.judul);
    print(super.tahunTerbit);
  }
}