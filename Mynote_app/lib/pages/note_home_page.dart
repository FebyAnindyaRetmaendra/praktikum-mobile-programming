import 'package:flutter/material.dart';

class NoteHomePage extends StatefulWidget {
  const NoteHomePage({super.key});

  @override
  State<NoteHomePage> createState() => _NoteHomePageState();
}

class _NoteHomePageState extends State<NoteHomePage> {
  List<Map<String, String>> notes = [
    {
      'bab': 'BAB VI',
      'nama': 'Febry Anindya R',
      'nim': '32602300095',
    }
  ];

  final TextEditingController babController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nimController = TextEditingController();

  void showForm({int? index}) {
    if (index != null) {
      babController.text = notes[index]['bab']!;
      namaController.text = notes[index]['nama']!;
      nimController.text = notes[index]['nim']!;
    } else {
      babController.clear();
      namaController.clear();
      nimController.clear();
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(index == null ? 'Tambah Data' : 'Edit Data'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: babController,
              decoration: const InputDecoration(labelText: 'BAB'),
            ),
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            TextField(
              controller: nimController,
              decoration: const InputDecoration(labelText: 'NIM'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                if (index == null) {
                  notes.add({
                    'bab': babController.text,
                    'nama': namaController.text,
                    'nim': nimController.text,
                  });
                } else {
                  notes[index] = {
                    'bab': babController.text,
                    'nama': namaController.text,
                    'nim': nimController.text,
                  };
                }
              });
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Note App'),
        backgroundColor: Colors.lightBlue,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: notes.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(
                notes[index]['bab']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Nama : ${notes[index]['nama']}\n'
                'NIM  : ${notes[index]['nim']}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.orange),
                    onPressed: () => showForm(index: index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        notes.removeAt(index);
                      });
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
