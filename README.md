# Penjelasan code:

## 1. Import Library

<pre>dart import 'dart:io';</pre>

Library dart:io digunakan untuk:
- membaca input dari keyboard (stdin.readLineSync()),
- menampilkan output ke terminal (stdout.write() atau print()).

## 2. Fungsi 

<pre> dart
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
</pre>

Penjelasan langkah per langkah:
- print() → menampilkan teks ke layar.
- stdout.write() → mirip print, tapi tanpa membuat baris baru.
- stdin.readLineSync() → membaca input dari user (string).
- int.parse() dan double.parse() → mengubah string input menjadi angka (int atau double).

Logika utama:
1. Program menampilkan menu untuk memilih jenis suhu asal (Celsius, Fahrenheit, atau Kelvin).
2. User memasukkan pilihan dan nilai suhu.
3. Program memanggil fungsi konversi sesuai pilihan menggunakan switch-case.

## 3. Fungsi Konversi
### a. Dari Celcius
<pre>
  void konversiDariCelsius(double c) {
  double f = (c * 9 / 5) + 32;
  double k = c + 273.15;
  print('Celsius ke Fahrenheit: $f °F');
  print('Celsius ke Kelvin: $k K');
}
</pre>
Rumus: 
- Fahrenheit = (C × 9/5) + 32
- Kelvin = C + 273.15

### b. Dari Fahrenheit
<pre>
void konversiDariFahrenheit(double f) {
  double c = (f - 32) * 5 / 9;
  double k = c + 273.15;
  print('Fahrenheit ke Celsius: $c °C');
  print('Fahrenheit ke Kelvin: $k K');
}
</pre>
Rumus: 
- Celsius = (F − 32) × 5/9
- Kelvin = Celsius + 273.15

### c. Dari Kelvin
<pre>
void konversiDariKelvin(double k) {
  double c = k - 273.15;
  double f = (c * 9 / 5) + 32;
  print('Kelvin ke Celsius: $c °C');
  print('Kelvin ke Fahrenheit: $f °F');
}
</pre>
Rumus: 
- Celsius = K − 273.15
- Fahrenheit = (C × 9/5) + 32

## 4. Logika Umum Program
1. User memilih suhu awal.
2. User memasukkan nilai suhu.
3. Program menghitung hasil konversi dan menampilkan ke layar.
4. Program menggunakan fungsi terpisah untuk tiap jenis satuan agar kode lebih terstruktur, mudah dibaca, dan bisa dikembangkan lagi (misal: menambahkan Reamur).
