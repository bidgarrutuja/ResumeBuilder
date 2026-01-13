import 'package:flutter/material.dart';
import '../models/resume.dart';

class ResumePreview extends StatelessWidget {
  final Resume resume;
  const ResumePreview({super.key, required this.resume});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(resume.name,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Email: ${resume.email}'),
            Text('Phone: ${resume.phone}'),
            Text('Address: ${resume.address}'),
            const SizedBox(height: 16),
            const Text('Education:', style: TextStyle(fontWeight: FontWeight.bold)),
            ...resume.education.map((e) => Text('- $e')),
            const SizedBox(height: 16),
            const Text('Experience:', style: TextStyle(fontWeight: FontWeight.bold)),
            ...resume.experience.map((e) => Text('- $e')),
          ],
        ),
      ),
    );
  }
}
