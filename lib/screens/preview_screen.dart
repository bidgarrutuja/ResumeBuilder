import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/resume.dart';
import '../widgets/resume_preview.dart';

class PreviewScreen extends StatelessWidget {
  final Resume resume;
  const PreviewScreen({super.key, required this.resume});

  Future<void> _generatePdf() async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(resume.name,
                style: pw.TextStyle(
                    fontSize: 24, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 8),
            pw.Text('Email: ${resume.email}'),
            pw.Text('Phone: ${resume.phone}'),
            pw.Text('Address: ${resume.address}'),
            pw.SizedBox(height: 16),
            pw.Text('Education:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
            ...resume.education.map((e) => pw.Text('- $e')),
            pw.SizedBox(height: 16),
            pw.Text('Experience:', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
            ...resume.experience.map((e) => pw.Text('- $e')),
          ],
        ),
      ),
    );
    await Printing.layoutPdf(onLayout: (format) => pdf.save());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Preview'),
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
              onPressed: _generatePdf,
              icon: const Icon(Icons.picture_as_pdf))
        ],
      ),
      body: SingleChildScrollView(
        child: ResumePreview(resume: resume),
      ),
    );
  }
}
