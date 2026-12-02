import 'mobil_listrik.dart';

void main() {
  MobilListrik mobil1 = MobilListrik("Tesla Model 3", 2024, 82);
  print("objek mobil 1 (constructor biasa) :");
  mobil1.tampilkaninfo();

  MobilListrik mobil2 = MobilListrik.kondisipabrik("Hyundai Ioniq 5", 2025);
  print("objek mobil 2 (named constructor):");
  mobil2.tampilkaninfo();
}
