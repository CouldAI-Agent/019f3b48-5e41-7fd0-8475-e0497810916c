import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:file_picker/file_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PDF Reference & Update',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const PdfSplitScreen(),
      },
    );
  }
}

class PdfSplitScreen extends StatefulWidget {
  const PdfSplitScreen({super.key});

  @override
  State<PdfSplitScreen> createState() => _PdfSplitScreenState();
}

class _PdfSplitScreenState extends State<PdfSplitScreen> {
  Uint8List? _pdf1Bytes;
  Uint8List? _pdf2Bytes;

  Future<void> _pickPdf1() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      withData: true,
    );
    if (result != null && result.files.single.bytes != null) {
      setState(() {
        _pdf1Bytes = result.files.single.bytes;
      });
    }
  }

  Future<void> _pickPdf2() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      withData: true,
    );
    if (result != null && result.files.single.bytes != null) {
      setState(() {
        _pdf2Bytes = result.files.single.bytes;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 600;
    
    Widget pdf1View = _pdf1Bytes == null
        ? Center(child: ElevatedButton(onPressed: _pickPdf1, child: const Text('Load Reference PDF (PDF 1)')))
        : Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('PDF 1: Reference', style: TextStyle(fontWeight: FontWeight.bold)),
                    IconButton(icon: const Icon(Icons.file_open), onPressed: _pickPdf1),
                  ],
                ),
              ),
              Expanded(child: SfPdfViewer.memory(_pdf1Bytes!)),
            ],
          );

    Widget pdf2View = _pdf2Bytes == null
        ? Center(child: ElevatedButton(onPressed: _pickPdf2, child: const Text('Load Update PDF (PDF 2)')))
        : Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('PDF 2: Update', style: TextStyle(fontWeight: FontWeight.bold)),
                    IconButton(icon: const Icon(Icons.file_open), onPressed: _pickPdf2),
                  ],
                ),
              ),
              Expanded(child: SfPdfViewer.memory(_pdf2Bytes!)),
            ],
          );

    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF Split Viewer'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: isDesktop
          ? Row(
              children: [
                Expanded(child: pdf1View),
                const VerticalDivider(width: 1, thickness: 1),
                Expanded(child: pdf2View),
              ],
            )
          : Column(
              children: [
                Expanded(child: pdf1View),
                const Divider(height: 1, thickness: 1),
                Expanded(child: pdf2View),
              ],
            ),
    );
  }
}
