import 'kendaraan.dart';

class MobilListrik extends Kendaraan {
  int? _kapasitasbaterai;

  set kapasitas(int k) => _kapasitasbaterai = k;
  int get kapasitas => _kapasitasbaterai!;

  MobilListrik(super.merk, super.tahun, this._kapasitasbaterai) : super();

  MobilListrik.kondisipabrik(super.merk, super.tahun, [this._kapasitasbaterai = 80]);

  void tampilkaninfo() {
    print('merk : ${super.merk}');
    print('tahun keluaran : ${super.tahun}');
    print('kapasitas baterai : $kapasitas kwh');
  }
}