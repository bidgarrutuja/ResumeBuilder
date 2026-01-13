import 'package:flutter/material.dart';
import '../models/resume.dart';
import 'preview_screen.dart';
import '../widgets/custom_textfield.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  List<TextEditingController> educationControllers = [];
  List<TextEditingController> experienceControllers = [];

  @override
  void initState() {
    super.initState();
    educationControllers.add(TextEditingController());
    experienceControllers.add(TextEditingController());
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    for (var c in educationControllers) c.dispose();
    for (var c in experienceControllers) c.dispose();
    super.dispose();
  }

  void _addEducationField() {
    setState(() {
      educationControllers.add(TextEditingController());
    });
  }

  void _addExperienceField() {
    setState(() {
      experienceControllers.add(TextEditingController());
    });
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Resume resume = Resume(
        name: nameController.text,
        email: emailController.text,
        phone: phoneController.text,
        address: addressController.text,
        education: educationControllers.map((e) => e.text).toList(),
        experience: experienceControllers.map((e) => e.text).toList(),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => PreviewScreen(resume: resume)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Resume')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                CustomTextField(
                  label: 'Name',
                  controller: nameController,
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Enter name' : null,
                ),
                CustomTextField(
                  label: 'Email',
                  controller: emailController,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Enter email';
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}')
                        .hasMatch(v)) return 'Enter valid email';
                    return null;
                  },
                ),
                CustomTextField(
                  label: 'Phone',
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Enter phone' : null,
                ),
                CustomTextField(
                  label: 'Address',
                  controller: addressController,
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Enter address' : null,
                ),
                const SizedBox(height: 16),
                const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Education',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16))),
                ...educationControllers.map(
                  (c) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: TextFormField(
                      controller: c,
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Enter education' : null,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                        labelText: 'Degree / Course',
                      ),
                    ),
                  ),
                ),
                TextButton.icon(
                    onPressed: _addEducationField,
                    icon: const Icon(Icons.add),
                    label: const Text('Add More Education')),
                const SizedBox(height: 16),
                const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Experience',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16))),
                ...experienceControllers.map(
                  (c) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: TextFormField(
                      controller: c,
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Enter experience' : null,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                        labelText: 'Job / Role',
                      ),
                    ),
                  ),
                ),
                TextButton.icon(
                    onPressed: _addExperienceField,
                    icon: const Icon(Icons.add),
                    label: const Text('Add More Experience')),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purpleAccent,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: const Text('Preview Resume', style: TextStyle(fontSize: 18)),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
