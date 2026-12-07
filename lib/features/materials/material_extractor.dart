import 'dart:io';
import 'package:syncfusion_flutter_pdf/pdf.dart';
class ExtractionResult {
  final String text;
  final bool success;
  const ExtractionResult(this.text,this.success);
}
class MaterialExtractor {
  Future<ExtractionResult> extract(File file,String extension) async {
    try {
      switch(extension.toLowerCase()) {
        case 'txt': case 'md': return ExtractionResult(await file.readAsString(),true);
        case 'pdf':
          final doc=PdfDocument(inputBytes:await file.readAsBytes());
          try { final text=PdfTextExtractor(doc).extractText(); return ExtractionResult(text,text.trim().isNotEmpty); } finally {doc.dispose();}
        default: return const ExtractionResult('',false);
      }
    } catch (_) {return const ExtractionResult('',false);}
  }
}
