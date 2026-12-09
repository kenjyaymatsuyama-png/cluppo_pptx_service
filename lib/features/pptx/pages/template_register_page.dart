import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../state/pptx_controller.dart';
import '../widgets/common/page_header.dart';
import '../widgets/templates/template_form.dart';
import '../widgets/templates/template_list_view.dart';

class TemplateRegisterPage extends StatelessWidget {
  const TemplateRegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PptxScope.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PageHeader(
                title: 'テンプレート登録',
                subtitle: '企画書生成に使用する PowerPoint テンプレートを登録します（MVP はダミー登録）。',
                actions: [
                  OutlinedButton.icon(
                    onPressed: () => context.go('/documents'),
                    icon: const Icon(Icons.arrow_back, size: 18),
                    label: const Text('資料一覧へ戻る'),
                  ),
                ],
              ),
              TemplateForm(
                isSubmitting: controller.isSubmitting,
                onCancel: () => context.go('/documents'),
                onSubmit: ({
                  required String name,
                  required String fileName,
                  required int fileSizeBytes,
                  String? description,
                }) async {
                  final created = await controller.registerTemplate(
                    name: name,
                    fileName: fileName,
                    fileSizeBytes: fileSizeBytes,
                    description: description,
                  );
                  if (!context.mounted) {
                    return;
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'テンプレート「${created.name}」を登録しました（ダミー保存）',
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              TemplateListView(templates: controller.templates),
            ],
          ),
        ),
      ),
    );
  }
}
