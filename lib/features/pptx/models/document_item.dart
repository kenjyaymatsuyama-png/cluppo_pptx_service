enum DocumentStatus {
  completed('完了'),
  draft('下書き'),
  generating('生成中');

  const DocumentStatus(this.label);

  final String label;
}

class DocumentItem {
  const DocumentItem({
    required this.id,
    required this.title,
    required this.templateId,
    required this.templateName,
    required this.markdownContent,
    required this.status,
    required this.updatedAt,
  });

  final String id;
  final String title;
  final String templateId;
  final String templateName;
  final String markdownContent;
  final DocumentStatus status;
  final DateTime updatedAt;
}
