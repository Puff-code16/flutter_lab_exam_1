import 'package:flutter/material.dart';
import '../widgets/animated_scale_button.dart';
import 'task_list_screen.dart';

class AddEditTaskScreen extends StatefulWidget {
  final Task? editTask;

  const AddEditTaskScreen({super.key, this.editTask});

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  String title = "";
  String category = "ส่วนตัว";
  DateTime? dueDate;

  @override
  void initState() {
    super.initState();
    if (widget.editTask != null) {
      title = widget.editTask!.title;
      category = widget.editTask!.category;
      dueDate = widget.editTask!.dueDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("เพิ่ม / แก้ไขงาน")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: title,
                decoration: const InputDecoration(labelText: "ชื่องาน"),
                validator: (v) =>
                    v == null || v.isEmpty ? "กรุณากรอกชื่องาน" : null,
                onSaved: (v) => title = v!,
              ),
              const SizedBox(height: 16),
              AnimatedScaleButton(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                    initialDate: dueDate ?? DateTime.now(),
                  );
                  if (picked != null && mounted) {
                    setState(() => dueDate = picked);
                  }
                },
                child: ElevatedButton(
                  onPressed: null,
                  child: Text(
                    dueDate == null
                        ? "เลือกวันที่"
                        : "${dueDate!.day}/${dueDate!.month}/${dueDate!.year}",
                  ),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: category,
                items: ["ส่วนตัว", "งาน", "ช้อปปิ้ง"]
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => category = v!),
                decoration: const InputDecoration(labelText: "หมวดหมู่"),
              ),
              const SizedBox(height: 20),
              AnimatedScaleButton(
                onTap: () {
                  if (_formKey.currentState!.validate() && dueDate != null) {
                    _formKey.currentState!.save();
                    Navigator.pop(
                      context,
                      Task(title: title, dueDate: dueDate!, category: category),
                    );
                  }
                },
                child: ElevatedButton(
                  onPressed: null,
                  child: const Text("บันทึก"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
