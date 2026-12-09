import 'package:cluppo_pptx_service/app.dart';
import 'package:cluppo_pptx_service/features/pptx/repositories/mock_pptx_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('資料一覧表示とヘッダー導線・新規作成ダミーフローが動作する', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      CluppoPptxApp(
        repository: MockPptxRepository(simulatedDelay: Duration.zero),
      ),
    );
    await tester.pumpAndSettle();

    // サイドメニュー「資料作成」と資料一覧画面の表示
    expect(find.text('資料作成'), findsOneWidget);
    expect(find.text('資料一覧'), findsOneWidget);
    expect(find.text('テンプレート登録'), findsOneWidget);
    expect(find.text('新規作成'), findsOneWidget);
    expect(find.text('ファミリートライアルからの段階的購入ご提案書'), findsOneWidget);

    // ヘッダーからテンプレート登録画面へ遷移
    await tester.tap(find.text('テンプレート登録'));
    await tester.pumpAndSettle();
    expect(find.text('新規テンプレート登録'), findsOneWidget);
    expect(find.text('Santa企画書テンプレート（20261205B）'), findsOneWidget);

    // サイドメニュー「資料作成」クリックで資料一覧へ戻る
    await tester.tap(find.text('資料作成'));
    await tester.pumpAndSettle();
    expect(find.text('資料一覧'), findsOneWidget);

    // ヘッダーから新規作成画面へ遷移し、サンプル読込→作成（ダミー）
    await tester.tap(find.text('新規作成'));
    await tester.pumpAndSettle();
    expect(find.text('資料の新規作成'), findsOneWidget);

    await tester.tap(find.text('サンプル読込'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('作成（ダミー）'));
    await tester.pumpAndSettle();

    // 資料一覧へ戻り、新規追加された資料が表示される
    expect(find.text('資料一覧'), findsOneWidget);
    expect(find.text('サンタ様_ファミリートライアルご提案書'), findsOneWidget);
  });

  testWidgets('狭い画面幅でも資料一覧テーブルがオーバーフローしない', (tester) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      CluppoPptxApp(
        repository: MockPptxRepository(simulatedDelay: Duration.zero),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('資料一覧'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
