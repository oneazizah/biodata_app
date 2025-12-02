import 'package:flutter/material.dart';
import 'detail_page.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final namaC = TextEditingController();
  final nimC = TextEditingController();
  final prodiC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Input Biodata")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: namaC,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: nimC,
              decoration: const InputDecoration(labelText: "NIM"),
            ),
            TextField(
              controller: prodiC,
              decoration: const InputDecoration(labelText: "Prodi"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      nama: namaC.text,
                      nim: nimC.text,
                      prodi: prodiC.text,
                    ),
                  ),
                );
              },
              child: const Text("Kirim"),
            )
          ],
        ),
      ),
    );
  }
}
