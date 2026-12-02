import 'dart:io';

File data = File('data.csv');

void main() {
  int pilihan = 0;

  do {
    print('\nMenu :');
    print('1. Daftar Produk');
    print('2. Input Produk Baru');
    print('3. Keluar');
    stdout.write('Pilihan : ');
    pilihan = int.parse(stdin.readLineSync()!);

    switch(pilihan) {
      case 1: bacaData(); break;
      case 2: inputDataBaru(); break;
    }
  } while(pilihan < 3);
}

void bacaData() {
  print('\nDaftar Produk');
  List<String> dataProduk = data.readAsLinesSync();
  List<int> kolom = [0, 0, 0, 0];
  print('==========================================================');
  for(var produk in dataProduk) {
    var row = produk.split(',');
    kolom[0] = kolom[0] > row[0].length ? kolom[0] : row[0].length;
    kolom[1] = kolom[1] > row[1].length ? kolom[1] : row[1].length;
    kolom[2] = kolom[2] > row[2].length ? kolom[2] : row[2].length;
    kolom[3] = kolom[3] > row[3].length ? kolom[3] : row[3].length;
  }
  for(var produk in dataProduk) {
    var row = produk.split(',');
    stdout.write('| ${row[0].padRight(kolom[0])} ');
    stdout.write('| ${row[1].padRight(kolom[1])} ');
    stdout.write('| ${row[2].padRight(kolom[2])} ');
    stdout.writeln('| ${row[3].padRight(kolom[3])} |');
  }
  print('==========================================================');

}

void inputDataBaru() {
  print('\nInput Produk Baru');

  stdout.write('Kode Produk : ');
  String kode = stdin.readLineSync()!;

  stdout.write('Nama Produk : ');
  String nama = stdin.readLineSync()!;

  stdout.write('Harga Jual : ');
  String harga = stdin.readLineSync()!;

  stdout.write('Stok : ');
  String stok = stdin.readLineSync()!;

  String dataInput = '\n$kode,$nama,$harga,$stok';

  if (!data.existsSync()) {
    data.createSync();
  }

  if (data.readAsStringSync().isEmpty) {
    data.writeAsStringSync('Kode Produk,Nama Produk,Harga Jual,Stok');
  }

  data.writeAsStringSync(dataInput, mode: FileMode.append);

  print('Data berhasil diinput.');
}