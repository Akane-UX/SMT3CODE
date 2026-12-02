class Kendaraan {
  String? _merk;
  int? _tahunkeluaran;

  set merk(String m) => _merk = m;
  set tahunkeluaran(int t) => _tahunkeluaran = t;

  String get merk => _merk!;
  int get tahun => _tahunkeluaran!;

  Kendaraan(String merk, int tahun) {
    _merk = merk;
    _tahunkeluaran = tahun;
  } 
}