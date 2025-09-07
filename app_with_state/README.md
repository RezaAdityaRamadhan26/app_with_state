Flutter App with State (Provider)

Aplikasi Flutter sederhana untuk latihan state management menggunakan package Provider.

## Fitur 
Home Screen :
Menampilkan nilai counter saat ini.

Tombol + untuk menambah nilai counter. :

Tombol menuju halaman History. :

History Screen :
Menampilkan daftar riwayat perubahan nilai counter.

## Widget Tree
MyApp
 └── ChangeNotifierProvider<CounterModel>
      └── MaterialApp
           ├── HomeScreen
           │    ├── Text("Current Value:")
           │    ├── Text(counter.value)
           │    ├── FloatingActionButton (+)
           │    └── Button (Lihat History)
           └── HistoryScreen
                └── ListView.builder (history items)

## Pendekatan State Management

Provider dipakai untuk memisahkan logic dan UI.
ChangeNotifier digunakan agar data bisa memberi tahu UI jika ada perubahan.

context.watch<T>() → untuk menampilkan data di UI.
context.read<T>() → untuk memicu aksi (increment, reset, dll).

## Alasan memakai Provider:
Mudah digunakan untuk aplikasi sederhana.
Rekomendasi resmi Flutter.
Cocok untuk berbagi state antar-halaman.

## Hasil Testing
Untuk Screenshots berada pada folder Screenshots dan Untuk video testing berada pada link Google Drive
Berikut : https://drive.google.com/drive/folders/1T8gUEanhKoL4Fp6IWifoCDJOIsYJDDRD?usp=sharing

    ## Struktur Projek
    lib/
      main.dart
      models/
        counter_model.dart
      screens/
        home_screen.dart
        history_screen.dart
    screenshots/
      demo.png
    README.md
    pubspec.yaml

## Kesimpulan 
Kesimpulan

Dua layar (Home + History) 
State management dengan Provider 
Dokumentasi README + bukti video 
Struktur project rapi 
