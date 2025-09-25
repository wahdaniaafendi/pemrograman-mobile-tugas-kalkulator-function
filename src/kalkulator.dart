import 'dart:io';

double tambah(double a, double b) => a + b;
double kurang(double a, double b) => a - b;
double kali(double a, double b) => a * b;
double bagi(double a, double b) {
  if (b == 0) {
    print("Error: Pembagian dengan nol tidak diperbolehkan.");
    return double.nan;
  }
  return a / b;
}
int modulus(int a, int b) {
  if (b == 0) {
    print("Error: Modulus dengan nol tidak diperbolehkan.");
    return 0;
  }
  return a % b;
}

void main() {
  print("=== Kalkulator Aritmatika Sederhana ===");
  print("Pilih operasi yang diinginkan:");
  print("1. Penjumlahan (+)");
  print("2. Pengurangan (-)");
  print("3. Perkalian (*)");
  print("4. Pembagian (/)");
  print("5. Modulus (%)");

  stdout.write("Masukkan pilihan (1-5): ");
  String? pilihan = stdin.readLineSync();

  if (pilihan == null || !['1', '2', '3', '4', '5'].contains(pilihan)) {
    print("Pilihan tidak valid.");
    return;
  }

  stdout.write("Masukkan angka pertama: ");
  double? angka1 = double.tryParse(stdin.readLineSync()!);

  stdout.write("Masukkan angka kedua: ");
  double? angka2 = double.tryParse(stdin.readLineSync()!);

  if (angka1 == null || angka2 == null) {
    print("Input angka tidak valid.");
    return;
  }

  switch (pilihan) {
    case '1':
      print("Hasil: ${tambah(angka1, angka2)}");
      break;
    case '2':
      print("Hasil: ${kurang(angka1, angka2)}");
      break;
    case '3':
      print("Hasil: ${kali(angka1, angka2)}");
      break;
    case '4':
      print("Hasil: ${bagi(angka1, angka2)}");
      break;
    case '5':
      print("Hasil: ${modulus(angka1.toInt(), angka2.toInt())}");
      break;
    default:
      print("Pilihan tidak valid.");
  }
}