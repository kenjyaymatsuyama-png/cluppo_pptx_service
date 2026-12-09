class TemplateItem {
  const TemplateItem({
    required this.id,
    required this.name,
    required this.fileName,
    required this.fileSizeBytes,
    required this.registeredAt,
    this.description,
  });

  final String id;
  final String name;
  final String fileName;
  final int fileSizeBytes;
  final DateTime registeredAt;
  final String? description;

  String get formattedFileSize {
    if (fileSizeBytes < 1024) {
      return '$fileSizeBytes B';
    }
    if (fileSizeBytes < 1024 * 1024) {
      return '${(fileSizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(fileSizeBytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }
}
