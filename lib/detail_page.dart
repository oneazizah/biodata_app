import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String nama;
  final String nim;
  final String prodi;

  const DetailPage({
    super.key,
    required this.nama,
    required this.nim,
    required this.prodi,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEmpty = nama.isEmpty && nim.isEmpty && prodi.isEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Biodata"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: isEmpty
            ? const Center(child: Text('Belum ada data. Silakan isi di tab Home.'))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Nama: $nama", style: const TextStyle(fontSize: 20)),
                  const SizedBox(height: 10),
                  Text("NIM: $nim", style: const TextStyle(fontSize: 20)),
                  const SizedBox(height: 10),
                  Text("Prodi: $prodi", style: const TextStyle(fontSize: 20)),
                ],
              ),
      ),
    );
  }
}
