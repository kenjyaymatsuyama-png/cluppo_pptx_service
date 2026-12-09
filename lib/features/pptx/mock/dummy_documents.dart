import '../models/document_item.dart';
import 'sample_markdown.dart';

final List<DocumentItem> initialDummyDocuments = [
  DocumentItem(
    id: 'doc-001',
    title: 'ファミリートライアルからの段階的購入ご提案書',
    templateId: 'tpl-santa-20261205b',
    templateName: 'Santa企画書テンプレート（20261205B）',
    markdownContent: sampleProposalMarkdown,
    status: DocumentStatus.completed,
    updatedAt: DateTime(2026, 12, 8, 11, 30),
  ),
  DocumentItem(
    id: 'doc-002',
    title: '春季ファミリー展示会プロモーション企画案',
    templateId: 'tpl-santa-20261205b',
    templateName: 'Santa企画書テンプレート（20261205B）',
    markdownContent: '# 表紙\n\n## タイトル\n\n春季ファミリー展示会プロモーション企画案',
    status: DocumentStatus.completed,
    updatedAt: DateTime(2026, 12, 7, 16, 45),
  ),
  DocumentItem(
    id: 'doc-003',
    title: '店舗試乗キャンペーン強化プラン（下書き）',
    templateId: 'tpl-santa-20261205b',
    templateName: 'Santa企画書テンプレート（20261205B）',
    markdownContent: '# 表紙\n\n## タイトル\n\n店舗試乗キャンペーン強化プラン',
    status: DocumentStatus.draft,
    updatedAt: DateTime(2026, 12, 6, 14, 15),
  ),
];
