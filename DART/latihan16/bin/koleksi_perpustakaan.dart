abstract class KoleksiPerpustakaan {
  String? _kodeKoleksi;
  String? _judul;
  int? _tahunTerbit;


  KoleksiPerpustakaan(this._kodeKoleksi, this._judul, this._tahunTerbit);

  KoleksiPerpustakaan.terbitanBaru(String kode, String judul) {
    _kodeKoleksi = kode;
    _judul = judul;
    _tahunTerbit = 2026;
  }

  String get kodeKoleksi => _kodeKoleksi!;
  String get judul => _judul!;
  int get tahunTerbit => _tahunTerbit!;


  set kodeKoleksi(String kode) => _kodeKoleksi = kode;
  set judul(String judul) {
    if(judul.isNotEmpty) {
      _judul = judul;
    } else {
      print('Judul tidak boleh kosong');
    }
  }
  set tahunTerbit(int tahun) => _tahunTerbit = tahun;

  void ringkasanInfo();
}