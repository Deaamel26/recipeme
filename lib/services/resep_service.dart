import '../models/resep.dart';

/// Data statis untuk Sprint 1. Sprint 2: diganti API/Firestore.
class ResepService {
  List<Resep> semua() => const [
        Resep(id: '1', judul: 'Nasi Goreng', kategori: 'Sarapan', menit: 15,
            bahan: ['Nasi putih', 'Telur', 'Bawang', 'Kecap manis'],
            langkah: ['Tumis bawang', 'Masukkan telur', 'Tambahkan nasi dan kecap']),
        Resep(id: '2', judul: 'Soto Ayam', kategori: 'Makan Siang', menit: 60,
            bahan: ['Ayam', 'Kunyit', 'Serai', 'Soun'],
            langkah: ['Rebus ayam', 'Tumis bumbu', 'Campur ke kaldu']),
        Resep(id: '3', judul: 'Es Pisang Ijo', kategori: 'Dessert', menit: 45,
            bahan: ['Pisang', 'Tepung beras', 'Santan', 'Sirup'],
            langkah: ['Balut pisang', 'Kukus', 'Sajikan dengan bubur sumsum']),
      ];
}
