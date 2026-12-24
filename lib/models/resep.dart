class Resep {
  final String id, judul, kategori;
  final int menit;
  final List<String> bahan, langkah;

  const Resep({
    required this.id,
    required this.judul,
    required this.kategori,
    required this.menit,
    required this.bahan,
    required this.langkah,
  });
}
