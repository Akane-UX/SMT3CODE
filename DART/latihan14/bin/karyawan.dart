class Karyawan {
  String? _nama;
  double? _gajiPokok;

  set nama (String nm) =>_nama = nm;
  set gajiPokok (double gp) => _gajiPokok = gp;

  String get nama => _nama!;
  double get gajiPokok => _gajiPokok!;
  
  Karyawan(String nama, double gaji) {
    _nama = nama;
    _gajiPokok = gaji;
  }
}