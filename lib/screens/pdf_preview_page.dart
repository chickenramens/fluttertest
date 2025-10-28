import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import '../services/pdf_service.dart';

class PdfPreviewPage extends StatelessWidget {
  const PdfPreviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF プレビュー'),
      ),
      body: PdfPreview(
        build: (format) => PdfService.generateRentalReceiptPdf(format),
      ),
    );
  }
}