import 'karyawan.dart';

class Manager extends Karyawan {
    double? _tunjangan;

    set tunjangan(double t) => _tunjangan = t;
    double get tunjangan => _tunjangan!;

    Manager(super.nama, super.gaji, this._tunjangan) : super();
    double hitungTotalGaji() {
        return super.gajiPokok + _tunjangan!;
    }
}