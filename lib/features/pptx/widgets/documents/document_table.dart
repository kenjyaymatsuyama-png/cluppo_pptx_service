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
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth),
            child: DataTable(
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
                      Text(
                        doc.title,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),
                    DataCell(Text(doc.templateName)),
                    DataCell(Text(_formatDateTime(doc.updatedAt))),
                    DataCell(DocumentStatusBadge(status: doc.status)),
                    DataCell(
                      TextButton.icon(
                        onPressed: () => onActionPressed(doc),
                        icon: const Icon(Icons.download_outlined, size: 18),
                        label: const Text('PPTX(ダミー)'),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
