import 'dart:io';

void main() {
  print('=== Program Konversi Suhu ===');
  print('Pilih satuan suhu asal:');
  print('1. Celsius');
  print('2. Fahrenheit');
  print('3. Kelvin');
  stdout.write('Masukkan pilihan (1/2/3): ');
  int pilihan = int.parse(stdin.readLineSync()!);

  stdout.write('Masukkan nilai suhu: ');
  double suhu = double.parse(stdin.readLineSync()!);

  print('\n=== Hasil Konversi ===');
  switch (pilihan) {
    case 1:
      konversiDariCelsius(suhu);
      break;
    case 2:
      konversiDariFahrenheit(suhu);
      break;
    case 3:
      konversiDariKelvin(suhu);
      break;
    default:
      print('Pilihan tidak valid!');
  }
}

void konversiDariCelsius(double c) {
  double f = (c * 9 / 5) + 32;
  double k = c + 273.15;
  print('Celsius ke Fahrenheit: $f °F');
  print('Celsius ke Kelvin: $k K');
}

void konversiDariFahrenheit(double f) {
  double c = (f - 32) * 5 / 9;
  double k = c + 273.15;
  print('Fahrenheit ke Celsius: $c °C');
  print('Fahrenheit ke Kelvin: $k K');
}

void konversiDariKelvin(double k) {
  double c = k - 273.15;
  double f = (c * 9 / 5) + 32;
  print('Kelvin ke Celsius: $c °C');
  print('Kelvin ke Fahrenheit: $f °F');
}