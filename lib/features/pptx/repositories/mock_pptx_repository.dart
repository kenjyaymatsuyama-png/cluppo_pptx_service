import '../mock/dummy_documents.dart';
import '../mock/dummy_templates.dart';
import '../models/document_item.dart';
import '../models/template_item.dart';
import 'pptx_repository.dart';

class MockPptxRepository implements PptxRepository {
  MockPptxRepository({
    List<DocumentItem>? initialDocuments,
    List<TemplateItem>? initialTemplates,
    this.simulatedDelay = const Duration(milliseconds: 500),
  })  : _documents = List<DocumentItem>.from(
          initialDocuments ?? initialDummyDocuments,
        ),
        _templates = List<TemplateItem>.from(
          initialTemplates ?? initialDummyTemplates,
        );

  final List<DocumentItem> _documents;
  final List<TemplateItem> _templates;
  final Duration simulatedDelay;
  int _docSequence = 100;
  int _templateSequence = 100;

  @override
  Future<List<DocumentItem>> fetchDocuments() async {
    return List<DocumentItem>.unmodifiable(_documents);
  }

  @override
  Future<DocumentItem> createDocument({
    required String title,
    required TemplateItem template,
    required String markdownContent,
  }) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    _docSequence += 1;
    final created = DocumentItem(
      id: 'doc-$_docSequence',
      title: title.trim(),
      templateId: template.id,
      templateName: template.name,
      markdownContent: markdownContent,
      status: DocumentStatus.completed,
      updatedAt: DateTime.now(),
    );
    _documents.insert(0, created);
    return created;
  }

  @override
  Future<List<TemplateItem>> fetchTemplates() async {
    return List<TemplateItem>.unmodifiable(_templates);
  }

  @override
  Future<TemplateItem> registerTemplate({
    required String name,
    required String fileName,
    required int fileSizeBytes,
    String? description,
  }) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    _templateSequence += 1;
    final trimmedDesc = description?.trim();
    final created = TemplateItem(
      id: 'tpl-$_templateSequence',
      name: name.trim(),
      fileName: fileName.trim(),
      fileSizeBytes: fileSizeBytes,
      description: (trimmedDesc == null || trimmedDesc.isEmpty)
          ? null
          : trimmedDesc,
      registeredAt: DateTime.now(),
    );
    _templates.insert(0, created);
    return created;
  }
}
