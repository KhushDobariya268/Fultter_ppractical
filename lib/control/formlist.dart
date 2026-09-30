import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../form_edit_delete.dart';

class FormList extends StatefulWidget {
  final int? editIndex;
  final Map<String, dynamic>? itemToEdit;

  const FormList({super.key, this.editIndex, this.itemToEdit});

  @override
  State<FormList> createState() => _FormListState();
}

class _FormListState extends State<FormList> {
  final nameCtrl = TextEditingController();
  String gender = 'M';
  bool agree = false;
  List<Map<String, dynamic>> items = [];
  int? selectedIndex;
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
    _load().then((_) {
      if (widget.editIndex != null && widget.itemToEdit != null) {
        setState(() {
          selectedIndex = widget.editIndex;
          nameCtrl.text = widget.itemToEdit!['name'] ?? '';
          gender = widget.itemToEdit!['gender'] ?? 'M';
          agree = widget.itemToEdit!['agree'] ?? false;
        });
      }
    });
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _persist() async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString(_key, jsonEncode(items));
  }

  void _resetForm() {
    nameCtrl.clear();
    setState(() {
      gender = 'M';
      agree = false;
      selectedIndex = null;
    });
  }

  Future<void> _saveOrUpdate() async {
    if (nameCtrl.text.trim().isEmpty) return;

    if (selectedIndex == null) {
      items.add({
        'name': nameCtrl.text,
        'gender': gender,
        'agree': agree,
      });
    } else {
      items[selectedIndex!] = {
        'name': nameCtrl.text,
        'gender': gender,
        'agree': agree,
      };
    }
    await _persist();
    _resetForm();

    if (!mounted) return;

    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FormEditDelete()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedIndex == null ? 'Add Entry' : 'Edit Entry'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Name'),
            ),

            RadioListTile<String>(
              title: const Text('Male'),
              value: 'M',
              groupValue: gender,
              onChanged: (v) => setState(() => gender = v!),
            ),

            RadioListTile<String>(
              title: const Text('Famale'),
              value: 'F',
              groupValue: gender,
              onChanged: (v) => setState(() => gender = v!),
            ),

            CheckboxListTile(
              title: const Text('I agree'),
              value: agree,
              onChanged: (v) => setState(() => agree = v!),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: _saveOrUpdate,
              child: Text(selectedIndex == null ? 'Save' : 'Update'),
            ),
          ],
        ),
      ),
    );
  }
}
