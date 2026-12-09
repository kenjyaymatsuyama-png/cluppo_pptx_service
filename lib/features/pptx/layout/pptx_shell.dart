import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PptxShell extends StatelessWidget {
  const PptxShell({
    super.key,
    required this.currentPath,
    required this.child,
  });

  final String currentPath;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDocumentsSelected = currentPath == '/documents';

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
                    leading: Icon(
                      isDocumentsSelected
                          ? Icons.description
                          : Icons.description_outlined,
                    ),
                    title: Text(
                      '資料作成',
                      style: TextStyle(
                        fontWeight: isDocumentsSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                    selected: isDocumentsSelected,
                    selectedTileColor: colorScheme.primaryContainer.withValues(
                      alpha: 0.75,
                    ),
                    selectedColor: colorScheme.primary,
                    hoverColor: colorScheme.surfaceContainerHighest.withValues(
                      alpha: 0.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: isDocumentsSelected
                          ? BorderSide(
                              color: colorScheme.primary.withValues(alpha: 0.4),
                            )
                          : BorderSide.none,
                    ),
                    onTap: () => GoRouter.of(context).go('/documents'),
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
