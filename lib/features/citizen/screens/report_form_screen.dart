// FILE: lib/citizen/screens/report_form_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../models/report_model.dart';
import '../../widgets/loading_dialog.dart';
import '../../widgets/snackbar_helper.dart';

class ReportFormScreen extends StatefulWidget {
  const ReportFormScreen({super.key});

  @override
  State<ReportFormScreen> createState() => _ReportFormScreenState();
}

class _ReportFormScreenState extends State<ReportFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String _description = '';
  File? _image;

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.camera);
    if (picked != null) {
      setState(() => _image = File(picked.path));
    }
  }

  void _submitReport() async {
    if (!_formKey.currentState!.validate() || _image == null) {
      showSnackBar(context, "Please fill all fields and capture a photo.");
      return;
    }

    _formKey.currentState!.save();

    showLoadingDialog(context, "Submitting Report...");

    await Future.delayed(const Duration(seconds: 2)); // Simulate API

    Navigator.pop(context); // close loading dialog
    Navigator.pop(context); // go back

    showSnackBar(context, "Report submitted successfully!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Report")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _image != null
                ? Image.file(_image!, height: 200, fit: BoxFit.cover)
                : const Placeholder(fallbackHeight: 200),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.camera_alt),
              label: const Text("Capture Photo"),
            ),
            const SizedBox(height: 16),
            Form(
              key: _formKey,
              child: TextFormField(
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Enter a description' : null,
                onSaved: (val) => _description = val!,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitReport,
              child: const Text("Submit Report"),
            ),
          ],
        ),
      ),
    );
  }
}
