import 'manager.dart';
void main() {
  Manager mgr = Manager("Budi Santoso", 8000000, 35000000);
  mgr.tunjangan = 4000000;
  print("Nama manager : ${mgr.nama}");
  print("Gaji Pokok : ${mgr.gajiPokok}");
  print("Tunjangan : ${mgr.tunjangan}");
  print("Total Pendapatan : ${mgr.hitungTotalGaji()}");
}
