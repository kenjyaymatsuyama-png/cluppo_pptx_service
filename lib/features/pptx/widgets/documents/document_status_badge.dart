import 'package:flutter/material.dart';

import '../../models/document_item.dart';

class DocumentStatusBadge extends StatelessWidget {
  const DocumentStatusBadge({
    super.key,
    required this.status,
  });

  final DocumentStatus status;

  @override
  Widget build(BuildContext context) {
    final (bgColor, fgColor) = switch (status) {
      DocumentStatus.completed => (
          const Color(0xFFE6F4EA),
          const Color(0xFF137333),
        ),
      DocumentStatus.draft => (
          const Color(0xFFF1F3F4),
          const Color(0xFF3C4043),
        ),
      DocumentStatus.generating => (
          const Color(0xFFE8F0FE),
          const Color(0xFF1967D2),
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: fgColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
