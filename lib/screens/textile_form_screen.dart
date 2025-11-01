import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/textile.dart';
import '../providers/textile_provider.dart';

class TextileFormScreen extends StatefulWidget {
  final Textile? editItem;
  const TextileFormScreen({super.key, this.editItem});

  @override
  State<TextileFormScreen> createState() => _TextileFormScreenState();
}

class _TextileFormScreenState extends State<TextileFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String code, name, type, color, supplier, notes;
  late double width, weight;

  @override
  void initState() {
    super.initState();
    final t = widget.editItem;
    code = t?.code ?? '';
    name = t?.name ?? '';
    type = t?.type ?? '';
    color = t?.color ?? '';
    width = t?.width ?? 0;
    weight = t?.weight ?? 0;
    supplier = t?.supplier ?? '';
    notes = t?.notes ?? '';
  }

  void _save() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    final textile = Textile(
      id: widget.editItem?.id,
      code: code,
      name: name,
      type: type,
      color: color,
      width: width,
      weight: weight,
      supplier: supplier,
      notes: notes,
    );
    final prov = Provider.of<TextileProvider>(context, listen: false);
    if (widget.editItem == null) {
      await prov.addTextile(textile);
    } else {
      await prov.updateTextile(textile);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.editItem == null ? 'เพิ่มผ้า' : 'แก้ไขผ้า')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                initialValue: code,
                decoration: const InputDecoration(labelText: 'รหัสผ้า'),
                validator: (v) => v!.isEmpty ? 'กรอกรหัส' : null,
                onSaved: (v) => code = v!,
              ),
              TextFormField(
                initialValue: name,
                decoration: const InputDecoration(labelText: 'ชื่อผ้า'),
                validator: (v) => v!.isEmpty ? 'กรอกชื่อ' : null,
                onSaved: (v) => name = v!,
              ),
              TextFormField(
                initialValue: type,
                decoration: const InputDecoration(labelText: 'ประเภทผ้า'),
                onSaved: (v) => type = v!,
              ),
              TextFormField(
                initialValue: color,
                decoration: const InputDecoration(labelText: 'สีผ้า'),
                onSaved: (v) => color = v!,
              ),
              TextFormField(
                initialValue: width.toString(),
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'ความกว้าง (cm)'),
                onSaved: (v) => width = double.tryParse(v!) ?? 0,
              ),
              TextFormField(
                initialValue: weight.toString(),
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'น้ำหนัก (g/m2)'),
                onSaved: (v) => weight = double.tryParse(v!) ?? 0,
              ),
              TextFormField(
                initialValue: supplier,
                decoration: const InputDecoration(labelText: 'ผู้จำหน่าย'),
                onSaved: (v) => supplier = v!,
              ),
              TextFormField(
                initialValue: notes,
                decoration: const InputDecoration(labelText: 'หมายเหตุ'),
                onSaved: (v) => notes = v!,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _save,
                child: const Text('บันทึก'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
