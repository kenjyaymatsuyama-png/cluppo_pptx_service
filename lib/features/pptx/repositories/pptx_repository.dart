import '../models/document_item.dart';
import '../models/template_item.dart';

abstract class PptxRepository {
  Future<List<DocumentItem>> fetchDocuments();

  Future<DocumentItem> createDocument({
    required String title,
    required TemplateItem template,
    required String markdownContent,
  });

  Future<List<TemplateItem>> fetchTemplates();

  Future<TemplateItem> registerTemplate({
    required String name,
    required String fileName,
    required int fileSizeBytes,
    String? description,
  });
}
