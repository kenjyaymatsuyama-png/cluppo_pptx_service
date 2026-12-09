import 'package:flutter/widgets.dart';

import '../models/document_item.dart';
import '../models/template_item.dart';
import '../repositories/pptx_repository.dart';

class PptxController extends ChangeNotifier {
  PptxController({required this.repository});

  final PptxRepository repository;

  List<DocumentItem> _documents = const [];
  List<TemplateItem> _templates = const [];
  bool _isLoading = false;
  bool _isSubmitting = false;

  List<DocumentItem> get documents => _documents;
  List<TemplateItem> get templates => _templates;
  bool get isLoading => _isLoading;
  bool get isSubmitting => _isSubmitting;

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    try {
      final results = await Future.wait<dynamic>([
        repository.fetchDocuments(),
        repository.fetchTemplates(),
      ]);
      _documents = results[0] as List<DocumentItem>;
      _templates = results[1] as List<TemplateItem>;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<DocumentItem> createDocument({
    required String title,
    required TemplateItem template,
    required String markdownContent,
  }) async {
    _isSubmitting = true;
    notifyListeners();
    try {
      final created = await repository.createDocument(
        title: title,
        template: template,
        markdownContent: markdownContent,
      );
      _documents = await repository.fetchDocuments();
      return created;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<TemplateItem> registerTemplate({
    required String name,
    required String fileName,
    required int fileSizeBytes,
    String? description,
  }) async {
    _isSubmitting = true;
    notifyListeners();
    try {
      final created = await repository.registerTemplate(
        name: name,
        fileName: fileName,
        fileSizeBytes: fileSizeBytes,
        description: description,
      );
      _templates = await repository.fetchTemplates();
      return created;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
}

class PptxScope extends InheritedNotifier<PptxController> {
  const PptxScope({
    super.key,
    required PptxController controller,
    required super.child,
  }) : super(notifier: controller);

  static PptxController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<PptxScope>();
    assert(scope != null, 'PptxScope not found in widget tree.');
    return scope!.notifier!;
  }
}
