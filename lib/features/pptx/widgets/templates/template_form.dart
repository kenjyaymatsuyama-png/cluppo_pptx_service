import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class TemplateForm extends StatefulWidget {
  const TemplateForm({
    super.key,
    required this.isSubmitting,
    required this.onSubmit,
    required this.onCancel,
  });

  final bool isSubmitting;
  final Future<void> Function({
    required String name,
    required String fileName,
    required int fileSizeBytes,
    String? description,
  }) onSubmit;
  final VoidCallback onCancel;

  @override
  State<TemplateForm> createState() => _TemplateFormState();
}

class _TemplateFormState extends State<TemplateForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _selectedFileName;
  int? _selectedFileSizeBytes;
  String? _fileError;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickPptxFile() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pptx'],
    );
    if (files.isEmpty) {
      return;
    }
    final picked = files.first;
    final size = await picked.length() ?? 0;
    if (!mounted) {
      return;
    }
    setState(() {
      _selectedFileName = picked.name;
      _selectedFileSizeBytes = size;
      _fileError = null;
      if (_nameController.text.trim().isEmpty) {
        _nameController.text = picked.name.replaceAll(
          RegExp(r'\.pptx$', caseSensitive: false),
          '',
        );
      }
    });
  }

  String _formatSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    }
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }

  Future<void> _handleSubmit() async {
    final isFormValid = _formKey.currentState?.validate() ?? false;
    final hasFile = _selectedFileName != null && _selectedFileSizeBytes != null;
    if (!hasFile) {
      setState(() {
        _fileError = 'PPTX ファイルを選択してください';
      });
    }
    if (!isFormValid || !hasFile) {
      return;
    }

    await widget.onSubmit(
      name: _nameController.text,
      fileName: _selectedFileName!,
      fileSizeBytes: _selectedFileSizeBytes!,
      description: _descriptionController.text,
    );

    if (!mounted) {
      return;
    }
    _formKey.currentState?.reset();
    _nameController.clear();
    _descriptionController.clear();
    setState(() {
      _selectedFileName = null;
      _selectedFileSizeBytes = null;
      _fileError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '新規テンプレート登録',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                enabled: !widget.isSubmitting,
                decoration: const InputDecoration(
                  labelText: 'テンプレート名 *',
                  hintText: '例: Santa企画書テンプレート（20261205B）',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'テンプレート名を入力してください';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                enabled: !widget.isSubmitting,
                decoration: const InputDecoration(
                  labelText: '説明（任意）',
                  hintText: '例: 企画書標準テンプレート（全11スライド）',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              const Text(
                'PPTX ファイル *（MVP ではファイル名とサイズのみ保持します）',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: widget.isSubmitting ? null : _pickPptxFile,
                    icon: const Icon(Icons.attach_file_outlined),
                    label: const Text('.pptx ファイルを選択'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _selectedFileName == null
                          ? '未選択'
                          : '$_selectedFileName（${_formatSize(_selectedFileSizeBytes!)}）',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _selectedFileName == null
                            ? colorScheme.onSurfaceVariant
                            : colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
              if (_fileError != null) ...[
                const SizedBox(height: 6),
                Text(
                  _fileError!,
                  style: TextStyle(color: colorScheme.error, fontSize: 12),
                ),
              ],
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: widget.isSubmitting ? null : widget.onCancel,
                    child: const Text('キャンセル'),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.icon(
                    onPressed: widget.isSubmitting ? null : _handleSubmit,
                    icon: widget.isSubmitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.save_outlined),
                    label: Text(
                      widget.isSubmitting ? '登録中...' : '登録（ダミー）',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
