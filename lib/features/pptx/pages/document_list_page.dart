import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/document_item.dart';
import '../state/pptx_controller.dart';
import '../widgets/common/empty_state.dart';
import '../widgets/common/page_header.dart';
import '../widgets/documents/document_table.dart';

class DocumentListPage extends StatefulWidget {
  const DocumentListPage({super.key});

  @override
  State<DocumentListPage> createState() => _DocumentListPageState();
}

class _DocumentListPageState extends State<DocumentListPage> {
  final _searchController = TextEditingController();
  DocumentStatus? _selectedStatus;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<DocumentItem> _filterDocuments(List<DocumentItem> source) {
    final query = _searchController.text.trim().toLowerCase();
    return source.where((doc) {
      final matchesQuery = query.isEmpty ||
          doc.title.toLowerCase().contains(query) ||
          doc.templateName.toLowerCase().contains(query);
      final matchesStatus =
          _selectedStatus == null || doc.status == _selectedStatus;
      return matchesQuery && matchesStatus;
    }).toList();
  }

  void _handleDummyDownload(DocumentItem doc) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '「${doc.title}」の PPTX 出力はダミー実装です（Python API 連携後に有効化予定）',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = PptxScope.of(context);
    final filtered = _filterDocuments(controller.documents);
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PageHeader(
            title: '資料一覧',
            subtitle: '作成した企画書 PPTX の一覧です。ヘッダーからテンプレート登録・新規作成へ進めます。',
            actions: [
              OutlinedButton.icon(
                onPressed: () => context.go('/templates'),
                icon: const Icon(Icons.layers_outlined, size: 18),
                label: const Text('テンプレート登録'),
              ),
              FilledButton.icon(
                onPressed: () => context.go('/documents/new'),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('新規作成'),
              ),
            ],
          ),
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: 320,
                        child: TextField(
                          controller: _searchController,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.search),
                            hintText: '資料名・テンプレート名で検索',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      SizedBox(
                        width: 200,
                        child: DropdownButtonFormField<DocumentStatus?>(
                          initialValue: _selectedStatus,
                          decoration: const InputDecoration(
                            labelText: 'ステータス',
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          items: [
                            const DropdownMenuItem<DocumentStatus?>(
                              value: null,
                              child: Text('すべて'),
                            ),
                            ...DocumentStatus.values.map(
                              (status) => DropdownMenuItem<DocumentStatus?>(
                                value: status,
                                child: Text(status.label),
                              ),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _selectedStatus = value;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (controller.isLoading)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 48),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (filtered.isEmpty)
                    EmptyState(
                      icon: Icons.description_outlined,
                      title: '該当する資料がありません',
                      description: '検索条件を変更するか、右上の「新規作成」から資料を作成してください。',
                      action: FilledButton.icon(
                        onPressed: () => context.go('/documents/new'),
                        icon: const Icon(Icons.add),
                        label: const Text('新規作成'),
                      ),
                    )
                  else
                    DocumentTable(
                      documents: filtered,
                      onActionPressed: _handleDummyDownload,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
