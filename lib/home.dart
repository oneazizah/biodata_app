import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nimController = TextEditingController();
  final TextEditingController prodiController = TextEditingController();
  final TextEditingController hobiController = TextEditingController();

  final List<Map<String, String>> biodataList = [];

  int? editingIndex; // Untuk menandai item yang sedang diedit

  void addOrUpdateData() {
    if (namaController.text.isEmpty ||
        nimController.text.isEmpty ||
        prodiController.text.isEmpty ||
        hobiController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua field harus diisi!')),
      );
      return;
    }

    setState(() {
      if (editingIndex == null) {
        // Tambah data baru
        biodataList.add({
          'nama': namaController.text,
          'nim': nimController.text,
          'prodi': prodiController.text,
          'hobi': hobiController.text,
        });
      } else {
        // Update data existing
        biodataList[editingIndex!] = {
          'nama': namaController.text,
          'nim': nimController.text,
          'prodi': prodiController.text,
          'hobi': hobiController.text,
        };
        editingIndex = null;
      }

      // Kosongkan field setelah submit
      namaController.clear();
      nimController.clear();
      prodiController.clear();
      hobiController.clear();
    });
  }

  void editData(int index) {
    setState(() {
      editingIndex = index;
      namaController.text = biodataList[index]['nama']!;
      nimController.text = biodataList[index]['nim']!;
      prodiController.text = biodataList[index]['prodi']!;
      hobiController.text = biodataList[index]['hobi']!;
    });
  }

  void deleteData(int index) {
    setState(() {
      biodataList.removeAt(index);
      if (editingIndex == index) editingIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Biodata App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.purple.shade600,
        elevation: 5,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Form modern dengan Card
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              elevation: 5,
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: namaController,
                      decoration: InputDecoration(
                        labelText: 'Nama',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        prefixIcon: const Icon(Icons.person),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: nimController,
                      decoration: InputDecoration(
                        labelText: 'NIM',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        prefixIcon: const Icon(Icons.confirmation_number),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: prodiController,
                      decoration: InputDecoration(
                        labelText: 'Prodi',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        prefixIcon: const Icon(Icons.school),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: hobiController,
                      decoration: InputDecoration(
                        labelText: 'Hobi',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        prefixIcon: const Icon(Icons.star),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: addOrUpdateData,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple.shade600,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(
                          editingIndex == null ? 'Tambah Data' : 'Update Data',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // List biodata modern
            Expanded(
              child: ListView.builder(
                itemCount: biodataList.length,
                itemBuilder: (context, index) {
                  final item = biodataList[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Colors.purple,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                      title: Text(
                        item['nama']!,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      subtitle: Text(
                          'NIM: ${item['nim']} | Prodi: ${item['prodi']} | Hobi: ${item['hobi']}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.orange),
                            onPressed: () => editData(index),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => deleteData(index),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
