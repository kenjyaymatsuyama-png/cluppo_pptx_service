import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../mock/sample_markdown.dart';
import '../models/template_item.dart';
import '../state/pptx_controller.dart';
import '../widgets/common/page_header.dart';
import '../widgets/documents/markdown_editor_field.dart';

class DocumentCreatePage extends StatefulWidget {
  const DocumentCreatePage({super.key});

  @override
  State<DocumentCreatePage> createState() => _DocumentCreatePageState();
}

class _DocumentCreatePageState extends State<DocumentCreatePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _markdownController = TextEditingController();

  String? _selectedTemplateId;

  @override
  void dispose() {
    _titleController.dispose();
    _markdownController.dispose();
    super.dispose();
  }

  void _handleLoadSample() {
    setState(() {
      if (_titleController.text.trim().isEmpty) {
        _titleController.text = 'サンタ様_ファミリートライアルご提案書';
      }
      _markdownController.text = sampleProposalMarkdown;
    });
  }

  Future<void> _handleSubmit(
    PptxController controller,
    List<TemplateItem> templates,
  ) async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final template = templates.firstWhere(
      (t) => t.id == _selectedTemplateId,
      orElse: () => templates.first,
    );

    final created = await controller.createDocument(
      title: _titleController.text,
      template: template,
      markdownContent: _markdownController.text,
    );
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('資料「${created.title}」を作成しました（ダミー実行）'),
      ),
    );
    context.go('/documents');
  }

  @override
  Widget build(BuildContext context) {
    final controller = PptxScope.of(context);
    final templates = controller.templates;
    final colorScheme = Theme.of(context).colorScheme;

    if (_selectedTemplateId == null && templates.isNotEmpty) {
      _selectedTemplateId = templates.first.id;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PageHeader(
                title: '資料の新規作成',
                subtitle: 'テンプレートと Markdown を指定して資料を作成します（MVP はダミー作成）。',
                actions: [
                  OutlinedButton.icon(
                    onPressed: () => context.go('/documents'),
                    icon: const Icon(Icons.arrow_back, size: 18),
                    label: const Text('資料一覧へ戻る'),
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
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: _titleController,
                          enabled: !controller.isSubmitting,
                          decoration: const InputDecoration(
                            labelText: '資料名 *',
                            hintText: '例: サンタ様_ご提案書',
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return '資料名を入力してください';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          initialValue: _selectedTemplateId,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'テンプレート *',
                            border: OutlineInputBorder(),
                          ),
                          items: templates
                              .map(
                                (tpl) => DropdownMenuItem<String>(
                                  value: tpl.id,
                                  child: Text(
                                    '${tpl.name}（${tpl.fileName}）',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: controller.isSubmitting
                              ? null
                              : (value) {
                                  setState(() {
                                    _selectedTemplateId = value;
                                  });
                                },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'テンプレートを選択してください';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        MarkdownEditorField(
                          controller: _markdownController,
                          enabled: !controller.isSubmitting,
                          onLoadSample: _handleLoadSample,
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: controller.isSubmitting
                                  ? null
                                  : () => context.go('/documents'),
                              child: const Text('キャンセル'),
                            ),
                            const SizedBox(width: 12),
                            FilledButton.icon(
                              onPressed: (controller.isSubmitting ||
                                      templates.isEmpty)
                                  ? null
                                  : () => _handleSubmit(controller, templates),
                              icon: controller.isSubmitting
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.play_arrow_outlined),
                              label: Text(
                                controller.isSubmitting
                                    ? '作成中...'
                                    : '作成（ダミー）',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
