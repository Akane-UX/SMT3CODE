mixin DapatDipinjam {
  bool sedangDipinjam = false;
  String namaPeminjam = "";

  void pinjam(String peminjam) {
    if(!sedangDipinjam) {
      sedangDipinjam = true;
      namaPeminjam = peminjam;
      print('Dipinjam oleh $peminjam');
    } else {
      print('Sedang dipinjam oleh $namaPeminjam');
    }
  }
  void kembalikan() {
    sedangDipinjam = false;
    namaPeminjam = "";
  }
}