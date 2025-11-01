import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/textile_provider.dart';
import '../models/textile.dart';
import 'textile_form_screen.dart';

class TextileListScreen extends StatefulWidget {
  @override
  State<TextileListScreen> createState() => _TextileListScreenState();
}

class _TextileListScreenState extends State<TextileListScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<TextileProvider>(context, listen: false).loadTextiles();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TextileProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Textile Manager')),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.items.isEmpty
              ? const Center(child: Text('ยังไม่มีข้อมูลผ้า'))
              : ListView.builder(
                  itemCount: provider.items.length,
                  itemBuilder: (ctx, i) {
                    final t = provider.items[i];
                    return ListTile(
                      title: Text(t.name),
                      subtitle: Text('${t.type} | ${t.color} | ${t.supplier}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => TextileFormScreen(editItem: t),
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              final confirm = await showDialog<bool>(
                                context: context,
                                builder: (_) => AlertDialog(
                                  title: const Text('ลบรายการนี้?'),
                                  content: Text('คุณต้องการลบ "${t.name}" ใช่ไหม?'),
                                  actions: [
                                    TextButton(
                                      child: const Text('ยกเลิก'),
                                      onPressed: () => Navigator.pop(context, false),
                                    ),
                                    ElevatedButton(
                                      child: const Text('ลบ'),
                                      onPressed: () => Navigator.pop(context, true),
                                    ),
                                  ],
                                ),
                              );
                              if (confirm == true) {
                                await provider.deleteTextile(t.id!);
                              }
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => TextileFormScreen()),
        ),
      ),
    );
  }
}
