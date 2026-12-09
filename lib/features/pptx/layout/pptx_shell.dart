import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PptxShell extends StatelessWidget {
  const PptxShell({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentPath = GoRouterState.of(context).uri.path;
    final isDocumentsFlow = currentPath.startsWith('/documents') ||
        currentPath.startsWith('/templates');

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.slideshow_outlined, size: 22),
            SizedBox(width: 10),
            Text(
              'Cluppo PPTX',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(height: 1, color: colorScheme.outlineVariant),
        ),
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 220,
            child: Material(
              color: colorScheme.surfaceContainerLowest,
              shape: Border(
                right: BorderSide(color: colorScheme.outlineVariant),
              ),
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 10,
                ),
                children: [
                  ListTile(
                    leading: const Icon(Icons.description_outlined),
                    title: const Text('資料作成'),
                    selected: isDocumentsFlow,
                    selectedTileColor: colorScheme.primaryContainer.withValues(
                      alpha: 0.55,
                    ),
                    selectedColor: colorScheme.onPrimaryContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    onTap: () => context.go('/documents'),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ColoredBox(
              color: colorScheme.surfaceContainerLow,
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
