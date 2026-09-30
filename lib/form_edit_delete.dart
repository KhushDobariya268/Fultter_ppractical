import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'control/formlist.dart';

class FormEditDelete extends StatefulWidget {
  const FormEditDelete({super.key});

  @override
  State<FormEditDelete> createState() => _FormEditDeleteState();
}

class _FormEditDeleteState extends State<FormEditDelete> {
  List<Map<String, dynamic>> items = [];
  static const _key = 'entries';

  Future<void> _load() async {
    final pref = await SharedPreferences.getInstance();
    final raw = pref.getString(_key);
    if (raw == null) return;
    final list = jsonDecode(raw) as List;
    setState(() {
      items = list.cast<Map<String, dynamic>>();
    });
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _persist() async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString(_key, jsonEncode(items));
  }

  Future<void> _delete(int index) async {
    setState(() {
      items.removeAt(index);
    });
    await _persist();
  }

  void _edit(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FormList(
          editIndex: index,
          itemToEdit: items[index],
        ),
      ),
    ).then((_) => _load());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Entries'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FormList()),
              ).then((_) => _load());
            },
          ),
        ],
      ),
      body: items.isEmpty
          ? const Center(child: Text('No entries found.'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  title: Text(item['name'] ?? ''),
                  subtitle: Text('Gender: ${item['gender']} | Agree: ${item['agree']}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _edit(index),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _delete(index),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
