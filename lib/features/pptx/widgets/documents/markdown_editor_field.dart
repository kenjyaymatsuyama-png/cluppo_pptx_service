import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class MarkdownEditorField extends StatelessWidget {
  const MarkdownEditorField({
    super.key,
    required this.controller,
    required this.onLoadSample,
    this.enabled = true,
  });

  final TextEditingController controller;
  final VoidCallback onLoadSample;
  final bool enabled;

  Future<void> _pickMarkdownFile(BuildContext context) async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['md', 'txt'],
    );
    if (files.isEmpty) {
      return;
    }
    final bytes = await files.first.readAsBytes();
    controller.text = utf8.decode(bytes, allowMalformed: true);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          runSpacing: 8,
          spacing: 12,
          children: [
            const Text(
              'Markdown 入力 *',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            Wrap(
              spacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: enabled ? () => _pickMarkdownFile(context) : null,
                  icon: const Icon(Icons.upload_file_outlined, size: 18),
                  label: const Text('.md を読み込む'),
                ),
                OutlinedButton.icon(
                  onPressed: enabled ? onLoadSample : null,
                  icon: const Icon(Icons.auto_fix_high_outlined, size: 18),
                  label: const Text('サンプル読込'),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          enabled: enabled,
          maxLines: 14,
          minLines: 10,
          decoration: const InputDecoration(
            hintText: '# 表紙\n\n## タイトル\n...',
            border: OutlineInputBorder(),
            alignLabelWithHint: true,
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Markdown の内容を入力してください';
            }
            return null;
          },
        ),
        const SizedBox(height: 6),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) {
            return Text(
              '文字数: ${value.text.length} 文字',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            );
          },
        ),
      ],
    );
  }
}
