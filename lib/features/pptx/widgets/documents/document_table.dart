import 'package:flutter/material.dart';

import '../../models/document_item.dart';
import 'document_status_badge.dart';

class DocumentTable extends StatelessWidget {
  const DocumentTable({
    super.key,
    required this.documents,
    required this.onActionPressed,
  });

  final List<DocumentItem> documents;
  final ValueChanged<DocumentItem> onActionPressed;

  String _formatDateTime(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$y/$m/$d $h:$min';
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 24,
        horizontalMargin: 16,
        headingRowColor: WidgetStateProperty.all(
          Theme.of(context).colorScheme.surfaceContainerHighest.withValues(
            alpha: 0.45,
          ),
        ),
        columns: const [
          DataColumn(label: Text('資料名')),
          DataColumn(label: Text('テンプレート')),
          DataColumn(label: Text('更新日時')),
          DataColumn(label: Text('ステータス')),
          DataColumn(label: Text('操作')),
        ],
        rows: documents.map((doc) {
          return DataRow(
            cells: [
              DataCell(
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 200,
                    maxWidth: 280,
                  ),
                  child: Text(
                    doc.title,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ),
              DataCell(
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 180,
                    maxWidth: 240,
                  ),
                  child: Text(
                    doc.templateName,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              DataCell(
                ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 130),
                  child: Text(_formatDateTime(doc.updatedAt)),
                ),
              ),
              DataCell(
                ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 96),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: DocumentStatusBadge(status: doc.status),
                  ),
                ),
              ),
              DataCell(
                ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 120),
                  child: TextButton.icon(
                    onPressed: () => onActionPressed(doc),
                    icon: const Icon(Icons.download_outlined, size: 18),
                    label: const Text('PPTX(ダミー)'),
                  ),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
