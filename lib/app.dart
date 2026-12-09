import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'features/pptx/repositories/mock_pptx_repository.dart';
import 'features/pptx/repositories/pptx_repository.dart';
import 'features/pptx/router/pptx_router.dart';
import 'features/pptx/state/pptx_controller.dart';

class CluppoPptxApp extends StatefulWidget {
  const CluppoPptxApp({
    super.key,
    this.repository,
  });

  final PptxRepository? repository;

  @override
  State<CluppoPptxApp> createState() => _CluppoPptxAppState();
}

class _CluppoPptxAppState extends State<CluppoPptxApp> {
  late final PptxController _controller;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _controller = PptxController(
      repository: widget.repository ?? MockPptxRepository(),
    )..initialize();
    _router = createPptxRouter();
  }

  @override
  void dispose() {
    _router.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PptxScope(
      controller: _controller,
      child: MaterialApp.router(
        title: 'Cluppo PPTX',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A73E8)),
          useMaterial3: true,
        ),
        routerConfig: _router,
      ),
    );
  }
}
